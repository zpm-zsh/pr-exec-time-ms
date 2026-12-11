#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

load_plugin colors
load_plugin pr-exec-time-ms

ago() { _pr_exec_time_ms_start=$(( EPOCHREALTIME - $1 )); run_hooks }

run_hooks
assert_eq '' "$pr_exec_time_ms" 'hidden when no command was timed'

ago 0.1
assert_eq '' "$pr_exec_time_ms" 'hidden below the default threshold'

PR_EXEC_TIME_MS_MIN=100
ago 0.412
assert_match '^ 4[0-9][0-9]ms$' "$(plain "$pr_exec_time_ms")" 'milliseconds form'

PR_EXEC_TIME_MS_MIN=500
ago 3.25
assert_match '^ 3\.[2-3]s$' "$(plain "$pr_exec_time_ms")" 'seconds form with one decimal'

ago 125.5
assert_eq ' 2m05s' "$(plain "$pr_exec_time_ms")" 'minutes form'

run_hooks
assert_eq '' "$pr_exec_time_ms" 'timer is reset after use'

PR_EXEC_TIME_MS_MIN=2000
ago 1.5
assert_eq '' "$pr_exec_time_ms" 'threshold assigned after load takes effect (hidden)'
PR_EXEC_TIME_MS_MIN=100
ago 0.3
assert_match 'ms$' "$(plain "$pr_exec_time_ms")" 'threshold assigned after load takes effect (shown)'

harness_finish
