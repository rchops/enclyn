# Enclyn

**Ask how your chip is built. Get an answer you can check, on a machine that is not connected to anything.**

The world's most valuable data is confidential, and the people who own it are locked out of AI. Enclyn is the AI those teams are allowed to use: a specialized system, not just a language model, that runs entirely on their own machines, tackling chip design first.

## How it works

The language model only reads your question. Code computes the answer from your own files, and every answer shows the file and the line it came from.

```
$ enclyn ask "what sits between ibex_core and ibex_alu?"

Question read as: module directly inside ibex_core that directly contains ibex_alu (1 found)
ANSWER: ibex_ex_block
  ibex_core.sv:588: ibex_ex_block #(
  ibex_ex_block.sv:113: ibex_alu #(
```

The first line says how your question was understood, so a misread question is easy to see.

## What version 0.1 does

- **Answers questions about structure:** what contains what, what sits between two blocks, how deep a block goes, everything above or below it.
- **Says what changed** between two versions of a design: modules, contents, ports and parameters, with file and line.
- **Learns your team's words** from the answers you confirm. Nothing is trained, and what it learned stays on your machine.

It installs with one command on Linux or in WSL, and once downloaded it runs with the network switched off.

## Measured

| Test | Result |
|---|---|
| 60 unseen questions about Gemmini, an open chip from Berkeley, with an 8 billion parameter model on a laptop | 57 right |
| The same about NVDLA, NVIDIA's open design. Nothing was tuned on it | 55 right |
| GPT-6.3 Astra and Claude Opus 5.6 on the same 60 Gemmini questions, December 30 | 25 and 29 from the question alone, 58 and 57 as cloud agents reading the whole design |
| Hard questions that need several steps, 288 in wordings it had never seen | from 42 to 137 right |
| Change report on 94 pairs of versions of three open designs, checked against git | 29,258 changes reported, all on changed lines |
| Time for one answer on a laptop with an 8 GB graphics card | 2.4 seconds in the middle |

We wrote the questions ourselves, about open designs. If you have a design that is harder, we would like to hear about it.

## Try it

On Linux, or on Windows inside WSL, one command downloads it, checks it and installs it. No admin rights needed:

```bash
curl -fsSL https://raw.githubusercontent.com/rchops/enclyn/main/install.sh | bash
```

At the end it offers to open Enclyn right away, on the example. After that, in any new terminal, open it on your design, the folder with your Verilog or SystemVerilog files:

```bash
enclyn /path/to/your/rtl
```

After that, `enclyn` opens the design you used last. Enclyn reads your files where they are and never changes them, so there is nothing to upload. An open processor, Ibex, comes with it, so `enclyn` on its own opens that first.

**What the command does**, and how to do it by hand: it downloads [version 0.1.1](https://github.com/rchops/enclyn/releases/tag/v0.1.1) in three parts, only because GitHub keeps each file under 2 GB and the package holds the 4.6 GB model, so it needs no network once downloaded. It asks you to accept the terms, checks every part, joins them, unpacks them into `~/enclyn` and runs the installer, which makes `enclyn` work in any folder. Then it asks whether to open Enclyn now. You can read [the script](install.sh) first, or download the three parts from the release page and follow the steps there. You need 8 GB of free memory and 14 GB of disk. On Windows, your files are under `/mnt/c/Users/yourname`.

On your own design, it is free for the first teams, in exchange for telling us what it got wrong. Write to rohancho@umich.edu.

Before you install, your legal team can read the [evaluation terms](TERMS.md): free for 90 days on up to 10 computers, and your data stays yours. The installer asks you to accept them.

[enclyn.xyz](https://enclyn.xyz)

Rohan Chopra, University of Michigan
