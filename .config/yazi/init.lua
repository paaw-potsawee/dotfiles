th.git = th.git or {}
th.git.unstaged = ui.Style():fg("blue")
th.git.staged = ui.Style():fg("blue")
th.git.deleted = ui.Style():fg("red")
th.git.untracked = ui.Style():fg("green")
th.git.untracked_sign = "U"
th.git.unstaged_sign = "M"
th.git.staged_sign = "M"
th.git.deleted_sign = "D"

require("git"):setup()
