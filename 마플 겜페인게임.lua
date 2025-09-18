local MarketplaceService = game:GetService("MarketplaceService")

local Player = game.Players.LocalPlayer
local GamepassID = 0000000000

script.Parent.MouseButton1Click:Connect(function()
    MarketplaceService:PromptGamePassPurchase(Player, GamepassID)
end)