---
name: buddy-reroll
description: Reroll Claude Code companion buddy by brute-forcing userID hashes. Find specific species, rarity, eye style, hat, shiny status, or high stats. Use when user wants to change their Claude Code pet/buddy/companion, or check what buddy a userID produces.
---

# Buddy Reroll

Brute-force search for Claude Code companion buddies with desired traits.

## Usage

Run the script with `bun` for accurate results (matches Claude Code's `Bun.hash`).
Node.js uses FNV-1a which does NOT match actual Claude Code results.

```
bun buddy-reroll.js [options]
```

## Options

| Flag | Description |
|------|-------------|
| `--species <name>` | Target species |
| `--rarity <name>` | Minimum rarity (common, uncommon, rare, epic, legendary) |
| `--eye <char>` | Target eye style |
| `--hat <name>` | Target hat |
| `--shiny` | Require shiny |
| `--min-stats [N]` | All stats >= N (default: 90) |
| `--max <N>` | Max iterations (default: 50000000) |
| `--count <N>` | Results to find (default: 3) |
| `--check <uid>` | Check what buddy a specific userID produces |

## Applying the result

After finding a desired uid, update `~/.claude/.credentials.json` — set the `userID` field to the found uid, then restart Claude Code.

## Script location

[buddy-reroll.js](buddy-reroll.js)
