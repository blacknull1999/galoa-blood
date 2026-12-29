# galoa

galoa solves mathematical problems with Claude Code and accepts a solution only after Lean 4 has checked the whole proof. It is written in [Blood](https://github.com/anomalyco/blood).

## Start

Download `galoa` for your system from the artifacts of the latest [build](../../actions/workflows/build.yml), or build it with Blood 0.0.26:

```bash
cd app && blood build --release -o ../galoa
```

Install Lean and Mathlib once (about 10 GB):

```bash
./galoa install_lean
```

Claude Code is found on your computer, or downloaded if it is missing. It uses your own login; `galoa agent_key 1` stores an API key instead, and `galoa agent_set 1 --base URL` sets the address of a gateway.

## Commands

`galoa help` lists every command and `galoa guide` is the full guide. The ones used most:

| Command | What it does |
| --- | --- |
| `galoa status` | what is ready and what is missing |
| `galoa solve "PROBLEM"` | solve a problem in words |
| `galoa show ID text` | read the solution |
| `galoa export ID proof.pdf` | save it as PDF, TeX or Lean |
| `galoa mcp` | MCP server on standard input and output |
| `galoa serve` | HTTP API and MCP on this computer only |

The window, voice and website are being moved over and are not in this version yet.

## What a solution means

The proof is checked by Lean. The translation of the problem from words into Lean is checked only by a second AI reading, so read the statement in Lean before you rely on a result.
