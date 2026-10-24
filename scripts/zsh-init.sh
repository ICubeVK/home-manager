#!/usr/bin/env zsh

_reminders_path="$HOME/.cache/_reminders"
mkdir -p "$_reminders_path"

# Factory function to create dynamic reminder commands
# Arguments:
#   1. command_name   (e.g., ngc)
#   2. interval_secs  (e.g., 604800 for 7 days)
#   3. start_msg      (Message printed when running the command)
#   4. success_msg    (Message printed when finished)
#   5. action_cmd     (The actual command(s) to execute)
make_reminder_task() {
  local func_name="$1"
  local interval="$2"
  local start_msg="$3"
  local success_msg="$4"
  local action_cmd="$5"
  local description="$6"

  local timestamp_file="$_reminders_path/$func_name"

  # Check timestamp on shell startup and show reminder if due
  if [[ ! -f "$timestamp_file" ]] || [[ $(( $(date +%s) - $(stat -c %Y "$timestamp_file" 2>/dev/null || echo 0) )) -gt interval ]]; then
    echo -e "\x1b[33m💡 Reminder: Time to run '$func_name' ($description)\x1b[0m"
  fi

  # Dynamically define the wrapper function
  eval "
    $func_name() {
      echo \"$start_msg\"
      eval \"$action_cmd\"
      
      # 3. Reset timestamp
      mkdir -p \"$_reminders_path\"
      touch \"$timestamp_file\"
      
      # 4. Final message
      echo \"$success_msg\"
    }
  "
}

# ==========================================
# REMINDERS 
# ==========================================

check-notifications() {
  # (Interval: 7 days = 604800 seconds)
  make_reminder_task "ngc" 604800 \
    "🧹 Running Nix store garbage collection..." \
    "✨ Cleanup finished and reminder reset for next week!" \
    "sudo nix store gc && sudo nix store optimise" \
    "nix store garbage collection"

  make_reminder_task "nfu" 604800 \
    "🧹 Running nixos's flake store update..." \
    "✨ flake.lock updated and reminder reset for next week!" \
    "sudo nix flake update --flake /etc/nixos" \
    "nixos flake store update"

  make_reminder_task "hfu" 604800 \
    "🧹 Running hm's flake store update..." \
    "✨ flake.lock updated and reminder reset for next week!" \
    "sudo nix flake update --flake $HOME/.config/home-manager" \
    "hm flake store update"

  make_reminder_task "ncg" 604800 \
    "🧹 Removing old generations..." \
    "Generations cleaned, see you again next week!" \
    "home-manager expire-generations '-30 days' && sudo nix profile \
    wipe-history --profile /nix/var/nix/profiles/system --older-than 30d" \
    "remove >30d old hm and nixos generations"

  make_reminder_task "col" 604800 \
    "🧹 System log vacuuming..." \
    "✨ journalctl cleaned and reminder reset for next month!" \
    "sudo journalctl --vacuum-time=30d" \
    "clear >30d old logs"

  make_reminder_task "fsa" 1209600 \
    "Audit failed services:" \
    "Done, reminder set for the week after the next one!" \
    "systemctl --failed" \
    "audit failed services"
}
# ==========================================
# GLOBAL UTILITIES
# ==========================================

reset-notifications() {
  command rm -f "$_reminders_path"/*(N)
  echo "All notifications have been reset!"
}

check-notifications