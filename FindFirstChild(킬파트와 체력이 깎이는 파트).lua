--킬파트--

local part = script.Parent

part.Touched:Connect(function(hit)
    local Humanoid = hit.Parent:FindFirstChild("Humanoid")
    if Humanoid then
        player.Health = 0
    end
end)

-- 킬 파트 완성 ! --

-- 체력 깎이는 파트 만들기 !! --

local part = script.Parent
local Debounce = false

part.Touched:Connect(function(hit)
    local humanoid = hit.Parent:WaitForChild("Humanoid")
    if Debounce == false then
        humanoid.Health -= 10
        Debounce = true
        wait(2)
        Debounce = false
    end
end)