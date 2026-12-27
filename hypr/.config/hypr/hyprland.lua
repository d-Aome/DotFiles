---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal = require('constants').terminal

-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/configuring/core/autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on('hyprland.start', function()
	hl.exec_cmd(terminal)
	hl.exec_cmd('nm-applet')
	hl.exec_cmd('hyprpaper ')
	hl.exec_cmd('wayle panel start')
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/configuring/core/environment-variables/

hl.env('XCURSOR_SIZE', '24')
hl.env('HYPRCURSOR_SIZE', '24')

-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/configuring/core/advanced-configuration/permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission('/usr/(bin|local/bin)/grim', 'screencopy', 'allow')
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")

-----------------------
---- LOOK AND FEEL ----
-----------------------
require('user-prefs')
---------------------
---- KEYBINDINGS ----
---------------------
require('bindings')
--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/configuring/core/rules/

-- Example window rules that are useful
require('windows')

-- Added by hyprmoncfg: its generated monitor rules load last, so nothing before this can override the applied layout.
do
	local path = (os.getenv('XDG_CONFIG_HOME') or os.getenv('HOME') .. '/.config') .. '/hypr/hyprmoncfg-monitors.lua'
	local file = io.open(path, 'r')
	if file then
		file:close()
		dofile(path)
	end
end

------------------
---- MONITORS ----
------------------
local hyprmoncfg_file = (os.getenv('XDG_CONFIG_HOME') or (os.getenv('HOME') .. '/Dotfiles'))
	.. '/hypr/.config/hypr/hyprmoncfg-monitors.lua'
local f = io.open(hyprmoncfg_file, 'r')
if f then
	f:close()
	dofile(hyprmoncfg_file)
end
