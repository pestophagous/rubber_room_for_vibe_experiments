#!/bin/bash

set -Eeuxo pipefail # https://vaneyckt.io/posts/safer_bash_scripts_with_set_euxo_pipefail/

THISDIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"


source $THISDIR/docker_args.bash

"${docker_exe}" stop --time=2 ${my_container_name} && "${docker_exe}" rm $_ #  https://stackoverflow.com/questions/35122773/single-command-to-stop-and-remove-docker-container

# Print some reminders to user:
echo "consider: sudo ${docker_exe} container prune -f && sudo ${docker_exe} image prune -f"
echo "consider: ${docker_exe} buildx prune -a"
