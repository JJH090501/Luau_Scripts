local part = script.Parent
local teleport = workspace.teleport

part.Touched:Connect(function(hit)
    local chr = hit.Parent
    if chr and chr:FindFirstChild("Humanoid") then
        local plr = chr:FindFirstChild("HumanoidRootPart")
        if chr then
            plr.CFrame = teleport.CFrame + Vector3.new(0, 3, 0)
        end
    end
end)

-- 버튼 누르면 이동

local button = script.Parent
local teleport = workspace.teleport
local player =

button.MouseButtonClick1:Connect(function()
    local 
end)