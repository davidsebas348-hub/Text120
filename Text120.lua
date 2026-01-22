-- ==============================
-- TOGGLE OCULTAR / RESTAURAR Drawer
-- ==============================
if not game:IsLoaded() then game.Loaded:Wait() end

local Workspace = game:GetService("Workspace")

-- Toggle global
if _G.DRAWER_HIDE_TOGGLE == nil then
	_G.DRAWER_HIDE_TOGGLE = true
else
	_G.DRAWER_HIDE_TOGGLE = not _G.DRAWER_HIDE_TOGGLE
end

print("DRAWER TOGGLE:", _G.DRAWER_HIDE_TOGGLE and "OCULTAR 👻" or "RESTAURAR ♻️")

-- Storage global para restaurar
if _G.DRAWER_BACKUP == nil then
	_G.DRAWER_BACKUP = {}
end
local backup = _G.DRAWER_BACKUP

-- ==============================
-- Funciones
-- ==============================
local function hideDrawer(drawer)
	if backup[drawer] then return end

	backup[drawer] = {
		Transparency = drawer.Transparency,
		CanCollide = drawer.CanCollide,
		CanTouch = drawer.CanTouch,
		CanQuery = drawer.CanQuery
	}

	drawer.Transparency = 1
	drawer.CanCollide = false
	drawer.CanTouch = false
	drawer.CanQuery = false
end

local function restoreDrawer(drawer)
	local data = backup[drawer]
	if not data then return end

	drawer.Transparency = data.Transparency
	drawer.CanCollide = data.CanCollide
	drawer.CanTouch = data.CanTouch
	drawer.CanQuery = data.CanQuery

	backup[drawer] = nil
end

-- ==============================
-- Procesar Drawers existentes
-- ==============================
for _, obj in ipairs(Workspace:GetDescendants()) do
	if obj:IsA("BasePart") and obj.Name == "Drawer" then
		if _G.DRAWER_HIDE_TOGGLE then
			hideDrawer(obj)
		else
			restoreDrawer(obj)
		end
	end
end

-- ==============================
-- Procesar Drawers que aparezcan después
-- ==============================
Workspace.DescendantAdded:Connect(function(obj)
	if obj:IsA("BasePart") and obj.Name == "Drawer" then
		task.wait()
		if not obj.Parent then return end

		if _G.DRAWER_HIDE_TOGGLE then
			hideDrawer(obj)
		end
	end
end)
