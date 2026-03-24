local function poop()
    local Players = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local VirtualUser = game:GetService("VirtualUser")
    
    local player = Players.LocalPlayer
    
    
    player.Idled:Connect(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end)
    
    local success, joinQueueEvent = pcall(function()
        return ReplicatedStorage:WaitForChild("events-@easy-games/lobby:shared/event/lobby-events@getEvents.Events", 10):WaitForChild("joinQueue", 10)
    end)
    
    if not success then
        warn("イベント取得失敗")
        return
    end
    
    local args = {{["queueType"] = "bedwars_to1"}}
    
    while task.wait(5) do
        local character = player.Character or player.CharacterAdded:Wait()
        local humanoid = character:WaitForChild("Humanoid")
        
        if player.Team and player.Team.Name == "Spectator" then
            task.wait(30)
            if player.Team.Name == "Spectator" then
                joinQueueEvent:FireServer(unpack(args))
                task.wait(1)
                humanoid.Health = 0
            end
        else
            joinQueueEvent:FireServer(unpack(args))
            task.wait(1)
            humanoid.Health = 0
        end
    end
end

task.wait(5)
poop()
