#!/bin/bash

set -Eeuxo pipefail # https://vaneyckt.io/posts/safer_bash_scripts_with_set_euxo_pipefail/

THISDIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
source $THISDIR/docker_args.bash

rm -f ${in_container_codebase_path} # if you don't remove it, the next line adds a circular symlink

# so that when i run a 'docker exec' gui-project-build from emacs, the file paths
# will lead me to the correct files on my host:
ln -sf "${on_host_codebase_path}"  ${in_container_codebase_path}


"${docker_exe}" run -t -d \
         --pull=never \
           ${my_args} \
           ${my_launch_args} \
           ${my_image_name}
