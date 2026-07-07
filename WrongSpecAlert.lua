local ADDON_NAME = ...

local frame = CreateFrame("Frame")
local checkGeneration = 0
local lastWarning
local warningSequence = 0

local warningFrame = CreateFrame("Frame", nil, UIParent)
warningFrame:SetAllPoints(UIParent)
warningFrame:Hide()

local warningText = warningFrame:CreateFontString(nil, "OVERLAY")
local fontPath, fontSize, fontFlags = GameFontNormalHuge:GetFont()
warningText:SetFont(fontPath, fontSize * 3, fontFlags)
warningText:SetPoint("TOP", UIParent, "TOP", 0, -360)
warningText:SetTextColor(1, 0.1, 0.1)
warningText:SetShadowColor(0, 0, 0, 1)
warningText:SetShadowOffset(3, -3)

local ROLE_NAMES = {
    TANK = TANK,
    HEALER = HEALER,
    DAMAGER = DAMAGER,
}

local function getSpec()
    local index = C_SpecializationInfo.GetSpecialization()
    if not index then
        return nil, nil
    end

    local _, name, _, _, role = C_SpecializationInfo.GetSpecializationInfo(index)
    return name, role
end

local function warn(selectedRole, specName, specRole)
    local message = string.format(
        "Wrong spec: %s is %s, you are %s",
        specName,
        ROLE_NAMES[specRole] or specRole,
        ROLE_NAMES[selectedRole] or selectedRole
    )

    DEFAULT_CHAT_FRAME:AddMessage("|cffff2020Wrong Spec Alert:|r " .. message)
    warningSequence = warningSequence + 1
    local sequence = warningSequence

    warningText:SetText((message:gsub(", ", ",\n", 1)))
    warningFrame:Show()
    PlaySound(SOUNDKIT.RAID_WARNING, "Master")

    C_Timer.After(5, function()
        if sequence == warningSequence then
            warningFrame:Hide()
        end
    end)
end

local function checkRole()
    local inInstance = IsInInstance()
    if not inInstance then
        lastWarning = nil
        return
    end

    local selectedRole = UnitGroupRolesAssigned("player")
    if selectedRole == "NONE" then
        return
    end

    local specName, specRole = getSpec()
    if not specName or not specRole then
        return
    end

    if selectedRole == specRole then
        lastWarning = nil
        return
    end

    local signature = selectedRole .. ":" .. specRole
    if signature ~= lastWarning then
        lastWarning = signature
        warn(selectedRole, specName, specRole)
    end

end

local function scheduleCheck(delay)
    checkGeneration = checkGeneration + 1
    local generation = checkGeneration

    C_Timer.After(delay or 0.5, function()
        if generation == checkGeneration then
            checkRole()
        end
    end)
end

frame:RegisterEvent("PLAYER_ENTERING_WORLD")
frame:RegisterEvent("PLAYER_ROLES_ASSIGNED")
frame:RegisterEvent("GROUP_ROSTER_UPDATE")
frame:RegisterEvent("ACTIVE_TALENT_GROUP_CHANGED")
frame:RegisterEvent("PLAYER_SPECIALIZATION_CHANGED")

frame:SetScript("OnEvent", function(_, event, unit)
    if event == "PLAYER_SPECIALIZATION_CHANGED" and unit ~= "player" then
        return
    end

    if event == "PLAYER_ENTERING_WORLD" then
        lastWarning = nil
        scheduleCheck(1)
    else
        scheduleCheck()
    end
end)

SLASH_WRONGSPECALERT1 = "/wsa"
SlashCmdList.WRONGSPECALERT = function(command)
    if command == "" then
        lastWarning = nil
        checkRole()
        return
    end

    print(string.format("%s: use /wsa", ADDON_NAME))
end
