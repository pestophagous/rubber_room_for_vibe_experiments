# Rubber Room For Vibe Experiments

Copy these files next to any git repo to work on it with Claude Code inside a
podman container.

## Goals

- Some experimentation with claude code cli.
- The ongoing (mutable) source code for the project will reside OUTSIDE (on the
  host).
- The claude config dir also resides OUTSIDE, so it is preserved across any
  teardown of the container.

## Benefits

The container is disposable, but the claude dir (login, settings, memory, session
history) is immortal. So you can:

- **Rebuild freely.** Add a tool to the `Dockerfile`, or start over from a clean
  image, then pick up an earlier conversation with `claude --resume`. (Keep
  `id_of_subproject` the same, because the in-container interpolated path
  `"/usr/mylocal/${id_of_subproject}_sourcecode"` must be kept stable if you
  wish for claude to treat it as the same historical, ongoing project.)
- **Let claude make a mess.** Whatever it installs or breaks inside the container is gone
  after a teardown. (Changes to the mounted code and claude dir are real, and they stay.)
- **Compare claude dirs.** Point `on_host_config_dir` at a different dir every few days,
  while working on the same code, to see whether one set of settings, instructions, and
  accumulated memory gives better outcomes on some axis you care about.
- **Snapshot a claude dir.** Copy it before an experiment, and go back to the copy if
  things get worse. (It contains login credentials, so don't publish it.)
- **Start with amnesia.** Use an empty claude dir to see how claude approaches the code
  with no memory of earlier sessions.

Switching claude dirs needs no image rebuild. Run `./stop_container_and_remove.sh`, edit
`settings.bash`, then run `./launch_in_background.sh`.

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
