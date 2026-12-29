# Problem sets and results for translating problems into Lean

Measured on 28 December 2026: Opus 5.6 read each problem in words and wrote a Lean 4 statement, one attempt per problem. Lean 4.35.0 and Mathlib compiled them; an AI of the same family (Claude) reread each statement to look for changes in meaning. No outside person has graded them, and the problems may already be in the model's training data.

| Run | Prompt | Compiled | Meaning changed |
|---|---|---|---|
| All of ProofNet#, 186 problems | `old` | 185 (problem 163 has a syntax error) | 0 |
| 156 problems of that set | `standard` | 156 | 0 |
| 48 problems in four languages | `old` | 48 | 0 |
| 24 hard problems, some deliberately false | `old` | 24 | 0 |
| 38 tricky problems | `short` | 38 | 0 |
| 37 tricky problems (one got no answer) | `full` | 37 | 0 |

The app uses `standard`: almost the same as `full`, with a few words changed. It states each condition that had to be added to the problem on a `-- added:` line.

Original problems with a missing condition: 7, 20, 76, 89, 96, 102, 178. Original problem with even and odd swapped: 97.

## Files
Each line of a `.jsonl` file is one problem; `index` is its number, counted from 0. `T7` is problem 7 of ProofNet#, `H` marks hard problems, `P` and `C` the four-language set.
- `problems/`: the problems in words. `proofnetsharp-test.jsonl` also has the original Lean answers.
- `prompts/`: the four prompts tried. The one the app uses now is in `src/engine/prompts.rs`.
- `results/`: the Lean statements by Opus. `compared-with-reference.jsonl` is Lean's own comparison of the 186 statements with the original answers.
- `geometry/`: 261 geometry problems with proofs.

The results were recovered from logs and compiled again, so many statements are squeezed onto one line. `76-prompt-standard.jsonl` has only the 76 statements that differ from the `old` ones, without their `-- added:` lines; the formulas of the other 80 match the `old` ones.

## Source
[ProofNet#](https://huggingface.co/datasets/PAug/ProofNetSharp), MIT licence, based on [ProofNet](https://huggingface.co/datasets/hoskinson-center/proofnet).
