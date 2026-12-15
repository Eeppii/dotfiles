---
applyTo: '**'
---

# ROS2 development layout

This folder is the single place for all ROS2 development. Never create ROS2 workspaces elsewhere.

- `repos/<repo>`: main clones, kept on the default branch (master/main). Read them to find source code. **Never edit, commit or build in them.**
- `ws/<task>/`: one isolated colcon workspace per task or feature, named after the feature (kebab-case, e.g. `remove-uncertain-objects`).
  - `src/<repo>`: a `git worktree` of `repos/<repo>` on a branch named `<task>`, one per repo the task touches.
  - `build/`, `install/`, `log/`: private colcon outputs; run `colcon build` from `ws/<task>/` only.
- `repos/.devcontainer`: symlink to the 7s_devcontainers clone. The single shared devcontainer (`testing_jammy_jazzy`) is started either from VS Code (open `~/ros2/repos`, reopen in container) or from the terminal with `ros2-task container up`; it mounts `$HOME`, so all `ws/<task>` folders are visible inside it.
- `mixin/`: shared colcon mixins.
- `ros2-task`: helper script that manages the above.

## Starting a task

```bash
~/ros2/ros2-task new <task> <repo> [<repo>...]   # Creates ws/<task>/src/<repo> worktrees from origin/<default>.
~/ros2/ros2-task add <task> <repo>...            # Adds more repos to an existing task.
~/ros2/ros2-task rm <task>                       # Removes workspace, worktrees and local branches (push first!).
~/ros2/ros2-task ls                              # Lists workspaces.
~/ros2/ros2-task update                          # Fast-forwards the main clones.
~/ros2/ros2-task clone <repo> <git-url>          # Adds a new repo to repos/.
~/ros2/ros2-task container up|down|status      # Starts/stops/inspects the shared devcontainer without VS Code.
~/ros2/ros2-task shell <task> [cmd...]           # Zsh (default) or command in the shared devcontainer, in ws/<task> (e.g. `shell <task> copilot`).
```

Rules:
1. Do all edits, builds and tests inside `ws/<task>/`, never in `repos/`.
2. Run `source install/setup.bash` only from the task's own workspace; do not source another task's `install/`.
3. Several agents may work in different tasks in parallel; do not touch other `ws/*` folders.
4. Use plain git inside `ws/<task>/src/<repo>` for commits and pushes. Do not run `git checkout`/`switch` to another branch there.
5. Run `ros2-task update` before creating a task if the clones may be stale.
6. Build and run ROS2 inside the one shared devcontainer, never one container per task. If `ros2-task shell` says the container is not running, run `ros2-task container up` (or ask the user to start it from VS Code) instead of creating another container.

## Workflows

- **Copilot CLI only:** `ros2-task container up` once, then per task `ros2-task new <task> <repo>...` and `ros2-task shell <task> copilot`, one terminal per task.
- **VS Code:** open `~/ros2/repos` and reopen in container once, then open a terminal in the container, `cd ~/ros2/ws/<task>` and run `copilot` there.
- Both use the same container, so they can be mixed. A stopped old container with the same name is recreated by `container up`.
