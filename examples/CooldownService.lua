--[[
    CooldownService
    A small server-side cooldown utility.
    Keep this ModuleScript in ServerScriptService or a server-only package.
]]

local CooldownService = {}
CooldownService.__index = CooldownService

function CooldownService.new()
    return setmetatable({_cooldowns = {}}, CooldownService)
end

function CooldownService:TryUse(player: Player, actionName: string, duration: number): boolean
    assert(duration >= 0, "Cooldown duration cannot be negative")
    local now = os.clock()
    local playerCooldowns = self._cooldowns[player]

    if not playerCooldowns then
        playerCooldowns = {}
        self._cooldowns[player] = playerCooldowns
    end

    if (playerCooldowns[actionName] or 0) > now then
        return false
    end

    playerCooldowns[actionName] = now + duration
    return true
end

function CooldownService:GetRemaining(player: Player, actionName: string): number
    local playerCooldowns = self._cooldowns[player]
    if not playerCooldowns then
        return 0
    end
    return math.max(0, (playerCooldowns[actionName] or 0) - os.clock())
end

function CooldownService:ClearPlayer(player: Player)
    self._cooldowns[player] = nil
end

return CooldownService
