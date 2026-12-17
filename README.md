# wend

Review code changes in the order they make sense. wend splits a pull request into the parts that changed together, puts them in reading order, explains each one and points at what to check, then posts your review to GitHub, all in your terminal.

**Download page: https://adesinah.github.io/wend-releases/**

This repository holds wend's releases, its Homebrew cask, the download page and the issue tracker. wend is completely free to use, and is not open source; see [TERMS.md](TERMS.md).

## Install

macOS and Linux:

```sh
curl -fsSL https://adesinah.github.io/wend-releases/install.sh | sh
```

Homebrew:

```sh
brew tap adesinah/wend https://github.com/adesinah/wend-releases
brew trust adesinah/wend
brew install adesinah/wend/wend
```

Or download a build from [Releases](https://github.com/adesinah/wend-releases/releases) and check it against `checksums.txt`.

## Languages

wend groups any change, in any language. In these it also reads the code: which functions changed, who calls them and which tests cover them.

| Language | Since |
| --- | --- |
| Go | v0.1.0 |
| TypeScript and JavaScript | v0.2.0 |
| Python | v0.2.0 |
| Dart | v0.2.0 |

Other languages are grouped file by file, with risk signals and the AI's explanations and questions. See the [download page](https://adesinah.github.io/wend-releases/#languages) for what each language covers.

## Get started

You need `git`, the GitHub CLI logged in (`gh auth login`), and, for AI notes, a coding agent logged in: Claude Code or Codex (`-agent claude-code|codex`, or *Coding agent* in settings). An Anthropic API key works too.

```sh
wend doctor     # checks your setup and says how to fix anything missing
wend            # review this branch (its open PR, or its commits)
wend 771        # review PR 771 of this repository
```

Press `?` in the review for every command.

## What leaves your machine

wend has no servers of its own.

- **Your coding agent's provider**, on your own login (Anthropic through Claude Code, or OpenAI through Codex), or Anthropic through your API key: the change being reviewed (diff excerpts, the PR description, `REVIEW.md`, files the agent opens to answer you), when AI notes are on or you ask a question. `-no-llm` turns AI notes off.
- **GitHub**, through your `gh` login: reads the PR; posts your review only when you finish and confirm.
- **PostHog**, only if you agree when wend first asks: anonymous usage counts under a random install id (timings, how much was read, asks accepted or dismissed, size buckets, languages, version, OS), never code, names, comments or prompts. `wend telemetry off` or `DO_NOT_TRACK=1` stops them.
- Logs and crash reports stay in `~/.local/state/wend` and hold no code; they leave only when you run `wend bug`.

## Report a problem

```sh
wend bug "what happened"            # bundles the session log and setup checks, shows you what is in it
wend bug "what happened" --issue    # also files it here, with the files in a secret gist (asks first)
```

Ideas and questions are welcome as [issues](https://github.com/adesinah/wend-releases/issues/new/choose).
