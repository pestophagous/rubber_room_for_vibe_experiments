#!/bin/bash

set -Eeuxo pipefail # https://vaneyckt.io/posts/safer_bash_scripts_with_set_euxo_pipefail/

THISDIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"


source $THISDIR/docker_args.bash

# Print any reminders to user
echo 'alias claude="claude --permission-mode manual"'

"${docker_exe}" exec \
  -w "${in_container_codebase_path}" \
  -it \
  ${my_args} \
  ${my_container_name} \
  /bin/bash
