push() {
  if [[ -z "$1" ]]; then
    echo 'Usage: gpush "commit message"'
    return 1
  fi

  git add . &&
  git commit -m "$1" &&
  git push
}

commit() {
  if [[ -z "$1" ]]; then
    echo 'Usage: gpush "commit message"'
    return 1
  fi

  git add . &&
  git commit -m "$1" &&
}

proj() {
  local dir
  dir=$(zoxide query -i) || return
  cd "$dir" || return
}

dev_context() {
  local branch="" dirty=""
  if git rev-parse --is-inside-work-tree &>/dev/null; then
    branch=$(git branch --show-current 2>/dev/null)
    [[ -n $branch ]] || branch=$(git rev-parse --short HEAD 2>/dev/null)
    [[ -n $(git status --porcelain 2>/dev/null) ]] && dirty="*"
  fi
  mkdir -p ~/.cache
  printf '%s\n%s\n%s\n' "$PWD" "$branch" "$dirty" > ~/.cache/devcontext
  local cwd_dir="${XDG_CACHE_HOME:-$HOME/.cache}/terminal-cwds"
  mkdir -p "$cwd_dir"
  printf '%s\n' "$PWD" > "$cwd_dir/$$.tmp"
  mv "$cwd_dir/$$.tmp" "$cwd_dir/$$"
}

terminal_cwd_cleanup() {
  local cwd_dir="${XDG_CACHE_HOME:-$HOME/.cache}/terminal-cwds"
  rm -f "$cwd_dir/$$" "$cwd_dir/$$.tmp"
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd dev_context
add-zsh-hook zshexit terminal_cwd_cleanup
