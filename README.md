# pr-exec-time-ms

Prompt segment showing how long the last command ran, with millisecond precision. An alternative to `zpm-zsh/pr-exec-time`.

Output variable: `pr_exec_time_ms` (empty, or one leading space followed by the time). Intended for the right prompt.

```sh
RPROMPT='$pr_exec_time_ms'
```

Formats: `412ms`, `3.2s`, `2m05s`. Time is measured with `EPOCHREALTIME` (`zsh/datetime`), no forks.

## Settings

Read on every prompt, so they can be changed after load.

| Variable | Default | Description |
|---|---|---|
| `PR_EXEC_TIME_MS_MIN` | `500` | Show the segment only when the last command ran at least this many milliseconds |

## Installation

```sh
zpm load zpm-zsh/pr-exec-time-ms
```

Glyphs: none.
