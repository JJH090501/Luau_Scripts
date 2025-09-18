local MarketPlaceService = game:GetService("MarketplaceService") -- 마켓플레이스 서비스 불러옴

local Item = game.ServerStorage.ClassicSword -- 아이템을 불러옴, 여기선 서버스토리지 안에 클래식소드라는 객체가 있음
local ID = 000000000 -- 여기다가 게임패스 ID 넣기

function GiveItem(Player)
    Item:Clone().Parent = Player:WaitForChild("Backpack") -- 위에서 불러온 아이템을 복사해서 플레이어의 인벤토리에 넣음
    Item:Clone().Parent = Player:WaitForChild("StarterGear") -- 위에서 불러온 아이템을 복사해서 스타터 기어에 넣음. 그러면 접속 시 플레이어는 아이템을 소지함
end

function GamePassPurchaseFinished(Player, GamePassID, PurchaseSuccess)
    if GamePassID == ID then
        if PurchaseSuccess == true then
            GiveItem(Player)
        end
    end
end

game.Players.PlayerAdded:Connect(function(Player) -- 플레이어가 게임에 들어오면 실행되는 함수임.
    if MarketPlaceService:UserOwnsGamePassAsync(Player.UserId, ID) then -- 플레이어가 게임패스를 소지 하고 있으면
        GiveItem(Player) -- GiveItem 함수를 실행함
    end
end)

-- 게임패스 구매를 완료했다고 뜨는 이벤트
MarketPlaceService.PromptGamePassPurchaseFinished:Connect(GamePassPurchaseFinished)