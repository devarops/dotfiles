#  ______                _   _                 
# |  ____|              | | (_)                
# | |__ _   _ _ __   ___| |_ _  ___  _ __  ___ 
# |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
# | |  | |_| | | | | (__| |_| | (_) | | | \__ \
# |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
#                                              

# Connect to the development server
devserver () {
  if [ -n "$TMUX" ]; then
    echo "❌ Please exit tmux before connecting to the development server." >&2
    return 1
  fi
  ssh devserver
}


# open a tmux session for a repo
open () {
  directory_name="${1%/}"                # remove trailing slash if present
  session_name="${directory_name//./_}"  # replace dots with underscores
  if ! tmux has-session -t "$session_name" 2>/dev/null; then
    echo "Creating tmux session '$session_name'..."
    if [ -d "$HOME/repositorios/$directory_name" ]; then
      tmux new -c "$HOME/repositorios/$directory_name" -d -s "$session_name"
    else
      tmux new -d -s "$session_name"
    fi
    tmux new-window -t "$session_name:2"
    tmux new-window -t "$session_name:3"
    tmux new-window -t "$session_name:4"
    tmux new-window -t "$session_name:5"
    sleep 2
    tmux send-keys  -t "$session_name:1" "vim ." ENTER
    tmux send-keys  -t "$session_name:2" "cd $HOME/repositorios/$directory_name" ENTER
    tmux send-keys  -t "$session_name:2" "dev-run" ENTER
    tmux send-keys  -t "$session_name:3" "cd $HOME/repositorios/$directory_name" ENTER
    tmux send-keys  -t "$session_name:3" "git pull" ENTER
    tmux send-keys  -t "$session_name:4" "cd $HOME/repositorios/$directory_name" ENTER
    tmux send-keys  -t "$session_name:4" "opencode ." ENTER
    tmux send-keys  -t "$session_name:5" "cd $HOME/repositorios/$directory_name" ENTER
    tmux send-keys  -t "$session_name:5" "pi --model deepseek-flash --prompt-template /home/evaro/.config/opencode/commands/" ENTER
  fi
  tmux switch-client -t "$session_name:1"
}


# close the tmux session for a repo, after syncing it
close () {
  directory_name="${1%/}"                # remove trailing slash if present
  session_name="${directory_name//./_}"  # replace dots with underscores
  repo_path="$HOME/repositorios/$directory_name"
  git -C "$repo_path" pull || return
  git -C "$repo_path" push || return
  status=$(git -C "$repo_path" status --porcelain)
  if [ -n "$status" ]; then
    echo "$status"
    echo "tmux session NOT closed ⇐ uncommitted changes"
    return
  fi
  tmux kill-session -t "$session_name"
}


# sync every repo under ~/repositorios: switch to develop, pull, push
sync-repos () {
  repo_root="$HOME/repositorios"
  failed=0
  found=0
  while IFS= read -r git_dir; do
    repo_dir="${git_dir%/.git}"
    found=1
    if ! switch_output=$(git -C "$repo_dir" switch develop 2>&1); then
      echo "❌ $repo_dir ⇐ cannot switch to develop: $switch_output" >&2
      failed=1
      continue
    fi
    if ! pull_output=$(git -C "$repo_dir" pull --ff-only 2>&1); then
      echo "❌ $repo_dir ⇐ pull failed: $pull_output" >&2
      failed=1
      continue
    fi
    if ! push_output=$(git -C "$repo_dir" push --no-verify 2>&1); then
      echo "❌ $repo_dir ⇐ push failed: $push_output" >&2
      failed=1
    fi
  done < <(find "$repo_root" -maxdepth 3 -name .git | sort)
  if [ "$found" -eq 0 ]; then
    echo "❌ No repositories found under $repo_root" >&2
    return 1
  fi
  return "$failed"
}


# Free writing
fw () {
  if ! tmux has-session -t free_writing; then
    tmux new -c $HOME/repositorios/b00d02_free_writing_2023 -d -s free_writing
    tmux new-window -t "free_writing:1"
    tmux send-keys -t free_writing:1 "git pull" ENTER
    tmux send-keys -t free_writing:1 "touch $HOME/repositorios/b00d02_free_writing_2023/$(date +%F).md" ENTER
    tmux send-keys -t free_writing:1 "vim $HOME/repositorios/b00d02_free_writing_2023/$(date +%F).md" ENTER
  fi
  tmux switch-client -t free_writing
}

#   ____  _   _                                  __ _           
#  / __ \| | | |                                / _(_)          
# | |  | | |_| |__   ___ _ __    ___ ___  _ __ | |_ _  __ _ ___ 
# | |  | | __| '_ \ / _ \ '__|  / __/ _ \| '_ \|  _| |/ _` / __|
# | |__| | |_| | | |  __/ |    | (_| (_) | | | | | | | (_| \__ \
#  \____/ \__|_| |_|\___|_|     \___\___/|_| |_|_| |_|\__, |___/
#                                                      __/ |    
#                                                     |___/     
#

# Write in the Omega Deck environment: fresh VM, provisioning, writing session.
omega_deck_journal () {
  local control="$HOME/repositorios/omega-deck/control"
  local vm_name="${OMEGA_DECK_VM_NAME:-omega-deck}"
  local ssh_key="${OMEGA_DECK_SSH_KEY:-$HOME/.ssh/id_ed25519}"
  local ip state

  make --directory "$control" create || return 1
  make --directory "$control" setup || return 1

  ip="$(multipass info "$vm_name" | awk -F': *' '$1 == "IPv4" { print $2; exit }')"
  if [ -z "$ip" ]; then
    echo "❌ Could not determine the Omega Deck VM IP address." >&2
    return 1
  fi

  ssh -t -A \
    -i "$ssh_key" \
    -o StrictHostKeyChecking=no \
    -o UserKnownHostsFile=/dev/null \
    "omega@${ip}" /usr/local/bin/omega-journal-session

  for _ in $(seq 1 30); do
    state="$(multipass info "$vm_name" 2>/dev/null | awk -F': *' '$1 == "State" { print $2; exit }')"
    [ "$state" = "Stopped" ] && break
    sleep 1
  done

  if [ "$state" = "Stopped" ]; then
    make --directory "$control" destroy
  else
    echo "Omega Deck VM '$vm_name' is still running."
    echo "Recover it and run 'make --directory $control destroy' when done."
  fi
}

# Activa modo Vim
set -o vi

# After each command, append to the history file and reread it
PROMPT_COMMAND="${PROMPT_COMMAND:+$PROMPT_COMMAND; history -a; history -c; history -r}"

# tmux
if [ ! -n "$TMUX" ] && [ ! -f /.dockerenv ]; then
  tmux new-session -A -s "🏠 home"
fi

# Muestra información sobre el sitema
fastfetch

# Muestra tareas pendientes
todo-init && batcat ~/todo.md
