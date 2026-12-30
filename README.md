# Rubber Room For Vibe Experiments

Copy these files next to any git repo to work on it with Claude Code inside a podman container.

## Goals

- Some experimentation with claude code cli.
- The ongoing (mutable) source code for the project will reside OUTSIDE (on the host).

## Prerequisites

From elsewhere (not in this sandbox repo), you would need:

- Any source code repository for whatever codebase you want to work on
- `podman` on the host
- A host directory `/usr/mylocal/` that you can write to (`launch_in_background.sh`
  creates a symlink there)

## Usage

First, edit the three values in `settings.bash`. It is the only file you need to
edit per project.

Then build and launch:

```
nano settings.bash # edit the file
./build_image.sh
./launch_in_background.sh
podman ps # now you see it is running
./get_bash_prompt_to_existing.sh
```

Refer to the file named `"docker_args.bash"` to see some useful variable
definitions (such as the configured name of the image and of the launched
container).
