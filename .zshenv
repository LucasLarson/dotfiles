#!/usr/bin/env sh

## Dotfiles and templates
mkdir -p -- "${HOME%/}"'/Documents/dotfiles' &&
  export DOTFILES="${HOME%/}"'/Documents/dotfiles' &&
  mkdir -p -- "${DOTFILES-}"'/custom' &&
  export custom="${DOTFILES-}"'/custom' &&
  mkdir -p -- "${DOTFILES-}"'/../Code/Template' &&
  export TEMPLATE="${DOTFILES-}"'/../Code/Template' &&
  mkdir -p -- "${DOTFILES-}"'/../Code/Default' &&
  export DEFAULT="${DOTFILES-}"'/../Code/Default'

## XDG
# https://specifications.freedesktop.org/basedir-spec/0.7/ar01s03.html
mkdir -p -- "${HOME%/}"'/.local/share' &&
  export XDG_DATA_HOME="${HOME%/}"'/.local/share'
mkdir -p -- "${HOME%/}"'/.config' &&
  export XDG_CONFIG_HOME="${HOME%/}"'/.config'
mkdir -p -- "${HOME%/}"'/.local/state' &&
  export XDG_STATE_HOME="${HOME%/}"'/.local/state'
mkdir -p -- '/usr/local/share' &&
  export XDG_DATA_DIRS="${XDG_DATA_DIRS:+${XDG_DATA_DIRS-}:}"'/usr/local/share'
mkdir -p -- '/usr/share' &&
  # this trailing slash is prescribed
  export XDG_DATA_DIRS="${XDG_DATA_DIRS:+${XDG_DATA_DIRS-}:}"'/usr/share/'
mkdir -p -- '/etc/xdg' &&
  export XDG_CONFIG_DIRS='/etc/xdg'
mkdir -p -- "${HOME%/}"'/.cache' &&
  export XDG_CACHE_HOME="${HOME%/}"'/.cache' &&
  touch -- "${XDG_CACHE_HOME-}"'/p10k-instant-prompt-'"${LOGNAME:-${USER:-${USERNAME-}}}"'.zsh'

# `XDG_RUNTIME_DIR` has no default and requires `700` permissions
mkdir -p -- "${TMPDIR:-${TEMP:-${TMP:-/tmp}}}"'/xdg_runtime_dir-'"${LOGNAME:-${USER:-${USERNAME-}}}" &&
  chmod -- 700 "${TMPDIR:-${TEMP:-${TMP:-/tmp}}}"'/xdg_runtime_dir-'"${LOGNAME:-${USER:-${USERNAME-}}}" &&
  export XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:=${TMPDIR:-${TEMP:-${TMP:-/tmp}}}/xdg_runtime_dir-${LOGNAME:-${USER:-${USERNAME-}}}}"

## $CDPATH
export CDPATH="${CDPATH:+${CDPATH-}:}${HOME%/}"

## Git
export GIT_MERGE_VERBOSITY=4

## GitHub
export GITHUB_ORG="${LOGNAME:-${USER:-${USERNAME-}}}"

## GitLab
# for `gitlab_create_repository`
export GITLAB_USERNAME="${LOGNAME:-${USER:-${USERNAME-}}}"

## Go
export GOPATH="${HOME%/}"'/.go'

## iCloud
test -d "${HOME%/}"'/Library/Mobile Documents' &&
  export ICLOUD="${HOME%/}"'/Library/Mobile Documents'

## Input Field Separators
# https://unix.stackexchange.com/a/220658
# https://pubs.opengroup.org/onlinepubs/9699919799/utilities/V3_chap02.html#tag_18_05_03
IFS="$(printf -- ' \t\n|')" &&
  export IFS="${IFS%'|'}"

## Locale
export LC_ALL='en_US.UTF-8'

## PAGER
export PAGER='less --file-size --ignore-case'
export MANPAGER="${PAGER-}"

## POSIX
# activated when set to any value (even empty)
# https://gnu.org/s/autoconf/manual/autoconf#index-POSIXLY_005fCORRECT
export POSIXLY_CORRECT="${POSIXLY_CORRECT:-1}"

## Rust
# https://github.com/mkrasnitski/git-power-rs/tree/2fc2906#installing
export CARGO_HOME="${HOME%/}"'/.cargo'

## SSH, GPG
find -- \
  "${DOTFILES-}"'/.gnupg' \
  "${DOTFILES-}"'/.ssh' \
  "${HOME%/}"'/.gnupg' \
  "${HOME%/}"'/.ssh' \
  -path "${DOTFILES-}"'/.gnupg/*' -prune -o \
  -path "${DOTFILES-}"'/.ssh/*' -prune -o \
  -path "${HOME%/}"'/.gnupg/*' -prune -o \
  -path "${HOME%/}"'/.ssh/*' -prune -o \
  -type d \
  -print 2>/dev/null |
  while IFS='' read -r -- directory; do
    find -- "${directory-}" \
      -type f \
      -exec chmod -- 600 {} +
    find -- "${directory-}" \
      -name '*.pub' \
      -type f \
      -exec chmod -- 644 {} +
    find -- "${directory-}" \
      -type d \
      -exec chmod -- 700 {} +
  done
# GPG
export GPG_TTY="${TTY-}"

## private
# shellcheck disable=SC1091
touch -- "${HOME%/}"'/.env' &&
  chmod -- 400 "${HOME%/}"'/.env' &&
  . "${HOME%/}"'/.env'
