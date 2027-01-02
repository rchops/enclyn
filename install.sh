#!/usr/bin/env bash
# Installs Enclyn with one command:
#
#   curl -fsSL https://enclyn.xyz/install.sh | bash
#
# It checks this machine, asks you to accept the terms, downloads the package from the GitHub release (three parts,
# because GitHub keeps each file under 2 GB), checks every part, unpacks it into ~/enclyn and runs its installer.
# No admin rights. Read it first if you like: every step is below. ENCLYN_DIR=/other/folder installs somewhere else.
set -euo pipefail

# Everything is inside main, called on the last line: if the download of this script stops halfway, nothing runs.
main() {
VERSION=0.1.1
NAME="enclyn-$VERSION-linux.tar"
FROM="${ENCLYN_FROM:-https://github.com/rchops/enclyn/releases/download/v$VERSION}"
SUMS="258fc3fc15953d309945df35b684a16cf25a3c123c3572d19704cd274b5cdd37  $NAME.part1
e96669949dac5193a81c38003198f8f588651b761e330999bd209b7e7acfefba  $NAME.part2
2f849d84fdc829ad6931580d2489911e85b4c79b98a4dd5d7aa4a518ed132c6b  $NAME.part3"
DIR="${ENCLYN_DIR:-$HOME/enclyn}"
TERMS=https://github.com/rchops/enclyn/blob/main/TERMS.md

fail() { echo "enclyn: $*" >&2; exit 1; }

[ "$(uname -s)" = Linux ] || fail "Enclyn runs on Linux, or on Windows inside WSL."
[ "$(uname -m)" = x86_64 ] || fail "Enclyn needs an x86 processor. This one is $(uname -m)."
for tool in curl tar sha256sum; do command -v $tool >/dev/null || fail "$tool is needed and is not installed."; done

if [ -x "$DIR/enclyn-$VERSION/enclyn" ]; then
  echo "Enclyn $VERSION is already installed in $DIR/enclyn-$VERSION. Start it with: enclyn"
  exit 0
fi

mkdir -p "$DIR"
free_kb=$(df -Pk "$DIR" | awk 'NR == 2 {print $4}')
[ "$free_kb" -ge $((14 * 1024 * 1024)) ] || fail "Enclyn needs 14 GB of free disk space in $DIR. There are $((free_kb / 1024 / 1024)) GB."

# The terms need a yes from a person, so the answer is read from the terminal, not from the pipe.
if [ "${ENCLYN_ACCEPT_TERMS:-}" != 1 ]; then
  echo "Enclyn is free to try for 90 days, on up to 10 computers. It sends nothing anywhere, and answers can be wrong."
  echo "The full terms: $TERMS"
  { exec 3</dev/tty; } 2>/dev/null || fail "Run this in a terminal, or accept the terms with ENCLYN_ACCEPT_TERMS=1."
  read -r -u 3 -p "Type yes to accept them: " answer
  [ "$answer" = yes ] || fail "Nothing was installed."
fi

echo "Downloading Enclyn $VERSION, about 5.7 GB in three parts. If it stops, run the same command again: it goes on where it stopped."
cd "$DIR"
for i in 1 2 3; do
  part="$NAME.part$i"; want="$(echo "$SUMS" | awk -v p="$part" '$2 == p {print $1}')"
  [ -f "$part" ] && [ "$(sha256sum "$part" | cut -d' ' -f1)" = "$want" ] && { echo "  part $i of 3 is already here"; continue; }
  echo "  part $i of 3"
  curl -fL --retry 5 --retry-delay 3 -C - --progress-bar -o "$part" "$FROM/$part" || curl -fL --retry 5 --progress-bar -o "$part" "$FROM/$part"
  [ "$(sha256sum "$part" | cut -d' ' -f1)" = "$want" ] || { rm -f "$part"; fail "part $i is damaged. Run the same command again to download it again."; }
done

echo "Unpacking..."
cat "$NAME.part1" "$NAME.part2" "$NAME.part3" | tar -xf -
rm -f "$NAME.part1" "$NAME.part2" "$NAME.part3"

"$DIR/enclyn-$VERSION/install.sh" --accept-terms

# This terminal started before enclyn was on its PATH, so offer to open the app from here, by its full path.
# ENCLYN_NO_START=1 skips the question.
echo
if [ "${ENCLYN_NO_START:-}" != 1 ] && { exec 4</dev/tty; } 2>/dev/null; then
  read -r -u 4 -p "Open Enclyn now? [Y/n] " open || open=n
  case "$open" in
    ""|y|Y|yes|Yes)
      echo "Opening Enclyn in your browser. It runs until you press Ctrl+C or close this terminal."
      echo "Next time, in a new terminal: enclyn"
      exec "$DIR/enclyn-$VERSION/enclyn" <&4 ;;
  esac
fi
echo "To start it, open a new terminal and type: enclyn"
}

main "$@"
