-- if #hl.get_monitors() == 2 then
-- 	for i = 5, 10 do
-- 		hl.workspace_rule({ workspace = tostring(i), monitor = hl.get_monitors()[2].name })
-- 	end
-- 	-- else
-- 	-- 	for i = 5, 10 do
-- 	-- 		hl.workspace_rule({ workspace = tostring(i), monitor = hl.get_monitors()[1].name })
-- 	-- 	end
-- end

local function apply_layout(removed)
	local internal, external
	for _, m in ipairs(hl.get_monitors()) do
		if m.name ~= removed and m.name ~= "FALLBACK" then
			if m.name:match("^eDP") then
				internal = m.name
			else
				external = external or m.name
			end
		end
	end

	local main = external or internal
	if not main then
		return
	end
	local side = (external and internal) or main

	for i = 1, 10 do
		local mon = i <= 5 and main or side
		hl.workspace_rule({
			workspace = tostring(i),
			monitor = mon,
			persistent = true,
			default = (i == 1 or i == 6),
		})
		-- rules alone may not move workspaces that already exist
		if hl.get_workspace(tostring(i)) then
			hl.dispatch(hl.dsp.workspace.move({ workspace = i, monitor = mon }))
		end
	end
end

-- short delay so Hyprland finishes setting up the monitors
local function schedule(removed)
	hl.timer(function()
		apply_layout(removed)
	end, { timeout = 500, type = "oneshot" })
end

hl.on("hyprland.start", function()
	schedule()
end)

hl.on("config.reloaded", function()
	schedule()
end)

hl.on("monitor.added", function()
	schedule()
end)

hl.on("monitor.removed", function(m)
	schedule(m.name)
end)
