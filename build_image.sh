#!/bin/bash

set -Eeuxo pipefail # https://vaneyckt.io/posts/safer_bash_scripts_with_set_euxo_pipefail/

THISDIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
source "$THISDIR/docker_args.bash"

"${docker_exe}" build --format docker \
  --build-arg ebh_other_dir="${tmp_subdir_shared_to_container}/" \
  -t "${my_image_name}" \
  "$THISDIR"
