# galoa

galoa solves mathematical problems with Claude Code and accepts a solution only after Lean 4 has checked the whole proof. It is written in [Blood](https://github.com/anomalyco/blood).

## Start

Download `galoa` for your system from the artifacts of the latest [build](../../actions/workflows/build.yml), or build it with Blood 0.0.26:

```bash
cd app && blood build --release -o ../galoa
```

Install Lean and Mathlib once (about 11 GB):

```bash
./galoa lean install
```

Open the interface in your browser:

```bash
./galoa
```

Claude Code is found on your computer, or downloaded if it is missing. It uses your own login. To use an API key instead, set `GALOA_KEY`, and `GALOA_BASE` if the key belongs to a gateway.

## Commands

| Command | What it does |
| --- | --- |
| `galoa` | the interface, on this computer only |
| `galoa solve PROBLEM.txt DIR [MINUTES]` | solve a problem in words, or a `.lean` file whose theorem is named `goal`; run it again with the same `DIR` to go on |
| `galoa mcp` | MCP server on standard input and output |
| `galoa ask QUESTION` | one question to Claude |
| `galoa lean search WORDS` | search Mathlib |
| `galoa lean check FILE` | check a Lean file |
| `galoa geometry solve FILE DIR SECONDS [NAME]` | prove a geometry problem without AI |

Checking a hard proof can take 12 GB of memory; `GALOA_LEAN_MEMORY` sets the limit in megabytes.

## What a solution means

The proof is checked by Lean. The translation of the problem from words into Lean is checked only by a second AI reading, so read the statement in Lean before you rely on a result.
