git() {
  local re='^[A-Za-z0-9-]+/[A-Za-z0-9._-]+$'
  if [[ $1 == clone && $2 =~ $re && ! -e $2 ]]; then
    local choice url repo="${2%:.git}"
    echo "ssh/http?"
    read -r "choice?> "

    case $choice in
      ssh|1) url="git@github.com:$repo" ;;
      http|2) url="https://github.com/$repo" ;;
      *) echo "git doesn't understand '$choice'" >&2; return 1 ;;
    esac
    command git clone "$url" "${@:3}"
  else
    command git "$@"
  fi
}
