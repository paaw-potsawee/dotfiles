th.git = th.git or {}
th.git.modified = ui.Style():fg("blue")
th.git.deleted = ui.Style():fg("red")
th.git.untracked = ui.Style():fg("green")
th.git.untracked_sign = "U"
th.git.modified_sign = "M"
th.git.deleted_sign = "D"

require("git"):setup()
