--[[
    PlayerLifecycle
    Server-side example showing per-player session setup and cleanup.
]]

local Players = game:GetService("Players")

type PlayerSession = {
    JoinedAt: number,
    Connections: {RBXScriptConnection},
}

local sessions: {[Player]: PlayerSession} = {}

local function setupPlayer(player: Player)
    if sessions[player] then
        return
    end

    local session: PlayerSession = {
        JoinedAt = os.time(),
        Connections = {},
    }
    sessions[player] = session

    table.insert(session.Connections, player.CharacterAdded:Connect(function(character)
        print(string.format("%s spawned as %s", player.Name, character.Name))
    end))

    print(string.format("Session started for %s", player.Name))
end

local function cleanupPlayer(player: Player)
    local session = sessions[player]
    if not session then
        return
    end

    for _, connection in session.Connections do
        connection:Disconnect()
    end

    sessions[player] = nil
    print(string.format("Session cleaned up for %s", player.Name))
end

Players.PlayerAdded:Connect(setupPlayer)
Players.PlayerRemoving:Connect(cleanupPlayer)

for _, player in Players:GetPlayers() do
    setupPlayer(player)
end
