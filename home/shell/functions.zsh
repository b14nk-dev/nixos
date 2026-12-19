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
