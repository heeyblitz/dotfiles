# Pomodoro timer, based on bashbunni's. Usage: pom

# Show a countdown for the given number of minutes. Ctrl+C cancels.
_pom_countdown() {
  local label=$1 end left
  end=$(($(date +%s) + $2 * 60))
  while left=$((end - $(date +%s))); [ "$left" -gt 0 ]; do
    printf '\r%s %02d:%02d ' "$label" $((left / 60)) $((left % 60))
    sleep 1 || return 1
  done
  printf '\r%s done    \n' "$label"
}

_pom_notify() {
  osascript -e "display notification \"$1\" with title \"Pomodoro\" sound name \"Glass\""
}

pom() (
  trap 'echo; exit 130' INT
  while true; do
    case $(gum choose "25/5" "50/10" "all done" --header "Choose a pomodoro split.") in
      25/5) work=25 rest=5 ;;
      50/10) work=50 rest=10 ;;
      *) exit 0 ;;
    esac
    _pom_countdown "Work" "$work" && _pom_notify "Work timer is up! Take a break."
    gum confirm "Ready for a break?" || continue
    _pom_countdown "Break" "$rest" && _pom_notify "Break is over! Get back to work."
  done
)
