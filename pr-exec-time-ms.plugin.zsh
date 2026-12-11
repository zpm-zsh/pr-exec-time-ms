#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

: ${PR_EXEC_TIME_MS_MIN:=500}

typeset -g pr_exec_time_ms
typeset -g _pr_exec_time_ms_start

zmodload zsh/datetime

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors
fi

function _pr_exec_time_ms_preexec() {
  _pr_exec_time_ms_start=$EPOCHREALTIME
}

function _pr_exec_time_ms() {
  pr_exec_time_ms=''

  [[ -n $_pr_exec_time_ms_start ]] || return 0

  local -i ms=$(( (EPOCHREALTIME - _pr_exec_time_ms_start) * 1000 ))
  _pr_exec_time_ms_start=''

  (( ms >= PR_EXEC_TIME_MS_MIN )) || return 0

  local text
  if (( ms < 1000 )); then
    text="${ms}ms"
  elif (( ms < 60000 )); then
    local -i tenths=$(( ms / 100 ))
    text="$(( tenths / 10 )).$(( tenths % 10 ))s"
  else
    local -i secs=$(( ms / 1000 ))
    printf -v text '%dm%02ds' $(( secs / 60 )) $(( secs % 60 ))
  fi

  pr_exec_time_ms=" %{${c[cyan]}${c[bold]}%}${text}%{${c[reset]}%}"
}

autoload -Uz add-zsh-hook
add-zsh-hook preexec _pr_exec_time_ms_preexec
add-zsh-hook precmd _pr_exec_time_ms
