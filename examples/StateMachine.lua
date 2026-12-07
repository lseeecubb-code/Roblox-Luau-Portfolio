--[[
    StateMachine
    Explicit state transitions with optional enter/exit callbacks.
]]

local StateMachine = {}
StateMachine.__index = StateMachine

function StateMachine.new(initialState: string, transitionMap: {[string]: {string}}?)
    return setmetatable({
        Current = initialState,
        _transitions = transitionMap or {},
        _handlers = {},
    }, StateMachine)
end

function StateMachine:SetHandler(stateName: string, onEnter: (() -> ())?, onExit: (() -> ())?)
    self._handlers[stateName] = {Enter = onEnter, Exit = onExit}
end

function StateMachine:CanTransition(nextState: string): boolean
    local allowedStates = self._transitions[self.Current]
    return allowedStates ~= nil and table.find(allowedStates, nextState) ~= nil
end

function StateMachine:Transition(nextState: string): (boolean, string?)
    if nextState == self.Current then
        return false, "Already in requested state"
    end
    if not self:CanTransition(nextState) then
        return false, string.format("Invalid transition: %s -> %s", self.Current, nextState)
    end

    local currentHandler = self._handlers[self.Current]
    if currentHandler and currentHandler.Exit then
        currentHandler.Exit()
    end

    self.Current = nextState
    local nextHandler = self._handlers[nextState]
    if nextHandler and nextHandler.Enter then
        nextHandler.Enter()
    end
    return true
end

return StateMachine
