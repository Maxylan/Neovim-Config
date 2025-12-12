-- @Maxylan "neomax" Global Icon Configuration 

-- Fallback to user @radvil2's icons 
local M = require("icons-fallback")

-- ..TODO! Define some personal icons you like!
M.Action.Close = "󰅙 "

M.Circle.Dotted = "󱥸"

M.Common.Heart = "󰋑"
M.Common.Hidden = ""

M.Diagnostics.Error = " "

M.WebDevIcons['module.ts'] = " "

M.KindIcons.File = ""
M.KindIcons.HiddenFile = "󰘓"

M.Folder.ArrowClosed = ""
M.Folder.ArrowOpened = ""
M.Folder.Hidden = "󱞞"

M.Git.Untracked = M.Common.Star
M.Git.Ignored = M.Common.Hidden

return M
