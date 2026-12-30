#!/bin/bash

if [ "${BASH_SOURCE[0]}" -ef "$0" ]
then
    echo "Hey, you should source this script, not execute it!"
    exit 1
fi

THISDIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"

export docker_exe="podman"

# Per-project values come only from settings.bash. Clear them first, so that values
# left in this shell by another sandbox can never be used by accident.
id_of_subproject=""
on_host_config_dir=""
on_host_codebase_path=""

if [ ! -f "${THISDIR}/settings.bash" ]
then
    echo "ERROR: missing ${THISDIR}/settings.bash" >&2
    return 1
fi
source "${THISDIR}/settings.bash"

if [ -z "${id_of_subproject}" ] ||
   [ -z "${on_host_config_dir}" ] ||
   [ -z "${on_host_codebase_path}" ]
then
    echo "ERROR: ${THISDIR}/settings.bash must set all required values" >&2
    return 1
fi
export id_of_subproject

my_container_name="${id_of_subproject}box${docker_exe}"
my_image_name="${id_of_subproject}${docker_exe}:latest"

my_in_container_config_mnt="/from_host/${id_of_subproject}_claudecfgdir/"

in_container_codebase_path="/usr/mylocal/${id_of_subproject}_sourcecode"

tmp_subdir_shared_to_container="/tmp/tmp_${my_container_name}"
mkdir -p "${tmp_subdir_shared_to_container}"

my_args="\
           -e DISPLAY=$DISPLAY \
           -e CLAUDE_CONFIG_DIR=${my_in_container_config_mnt} \
           -e ebh_other_dir=${tmp_subdir_shared_to_container}/ \
           "


# Supposedly the --memory and --memory-swap arguments are going to prevent (or lessen)
# my negative experience wherein a resource-intensive build in the container is causing
# thrashing for my entire laptop then OOM killer kills things on my host (not in the
# container).
# Apparently:
#   Setting --memory-swap equal to --memory means the container gets no swap. No way for
#      container to cause swapping, hence (we hope) no way for container to freeze whole laptop.
#   However, if the build goes over the limit, the kernel's OOM killer is expected to
#   kill a cc1plus process, which means the build fails. (will this bring me new woe?)
my_launch_args="\
  --userns=keep-id \
  --group-add keep-groups \
           --name ${my_container_name} \
           --memory 22g --memory-swap 22g \
           --device=/dev/snd \
           --hostname ${my_container_name}-ubuntu-24 \
           -v ${on_host_config_dir}:${my_in_container_config_mnt} \
           -v ${on_host_codebase_path}:${in_container_codebase_path} \
           -v ${tmp_subdir_shared_to_container}:${tmp_subdir_shared_to_container} \
           "

# ${in_container_codebase_path} is referenced in launch_in_background.sh
