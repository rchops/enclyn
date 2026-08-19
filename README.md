# Enclyn

**Specialized AI that runs entirely on your own machine, zero network egress.
Built for the teams whose data is too confidential for the cloud.**

[enclyn.xyz](https://enclyn.xyz)  ·  [Open benchmark](https://github.com/Enclyn/enclyn-benchmark)

---

## The problem

The organizations with the most valuable, most regulated data, like chip designers, hospitals,
law firms, and defense, often *legally or contractually cannot* send it to cloud AI. Zero-retention
agreements don't cover ITAR-controlled silicon or foundry-NDA'd designs. So the people who would
benefit most from AI are the ones locked out of it.

## What Enclyn is

A platform for **specialized, fully-local models** that reason over an organization's most
confidential data, air-gapped, with nothing leaving the machine. The first product analyzes
**RTL (chip design)**: ask natural-language questions about your hardware and get grounded
answers from the real source.

Two guarantees:

- **Structural facts are computed, not generated:** instantiation, connectivity, and counts are
  exact and hallucination-free.
- **Everything else, a local model reasons out.** We publish the honest gap between it and
  frontier cloud tooling, because most of this space doesn't.

The engine is domain-agnostic: one thin adapter per field. RTL is the wedge and the proof, and
the same platform extends to any domain with data too sensitive for the cloud.

## Proof: the open benchmark

We open-source the benchmark we measure ourselves on, so the claims are checkable, not marketing:
**[github.com/Enclyn/enclyn-benchmark](https://github.com/Enclyn/enclyn-benchmark).**

---

## Latest (August 2026): a fully-local model that beats the base open model ~2×

We distilled a **domain-specialized local model** for RTL reasoning. On our hardest held-out
reasoning benchmark it roughly **doubles the accuracy of the base open model** (Llama-3.1-8B),
while running **fully air-gapped**.

- **~2× the pass rate of base** on held-out hard RTL reasoning (judge-graded): **~30% vs ~15%**
  on our 40-question held-out set, and ahead on a second held-out set too.
- The specialization now lives **in the model itself**, not just the surrounding tools.
- **Honest caveats:** these are the hardest multi-hop questions, so absolute accuracy still leaves
  real headroom, and it's measured on fixed held-out sets the model never trained on.

**How, briefly:** correctness-filtered distillation (every training answer verified by a
deterministic checker), retrieval-augmented and rationale-supervised fine-tuning
([RAFT](https://arxiv.org/abs/2403.10131) + [distilling step-by-step](https://arxiv.org/abs/2305.02301)),
and a scaled set of verifiable hard reasoning questions, an approach that succeeded where naive
imitation distillation had regressed.

---

## Open-core

- **Open:** the benchmark, for adoption, trust, and honest measurement.
- **Proprietary:** the engine, the specialized models, and the air-gapped deployment.

## Contact

Rohan · [founders@enclyn.xyz](mailto:founders@enclyn.xyz) · [enclyn.xyz](https://enclyn.xyz)
