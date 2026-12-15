---
name: ros2-workspaces-dev-workflow
description: How ROS2 development is organized under ~/ros2 (main clones in repos/, one isolated colcon workspace with git worktrees per task in ws/<task>/). Use when starting, finding source for, building, or cleaning up any ROS2 feature or task, or when the user mentions ros2-task, worktrees, or workspaces.
---

Read and follow `~/.copilot/instructions/ros2-workspaces-dev-workflow.instructions.md`; it is the single source of truth for the layout and rules.

Summary: source lives in `~/ros2/repos/<repo>` (read-only for you, on master). For every feature, create a task workspace with `~/ros2/ros2-task new <task> <repo>...` (then work in the single shared devcontainer via `ros2-task shell <task>`, or VS Code attached to it), which makes `~/ros2/ws/<task>/src/<repo>` git worktrees on branch `<task>`. Edit, build (`colcon build`) and test only inside `~/ros2/ws/<task>/`.
