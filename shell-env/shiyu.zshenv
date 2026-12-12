#!/bin/zsh

path=(
  "${HOME}/.cargo/bin"
  "${HOME}/.elan/bin"
  "${HOME}/.juliaup/bin"
  "${HOME}/.fzf/bin"
  "${HOME}/.opencode/bin"
  "${HOME}/.local/bin"
  $path
)
export PATH
