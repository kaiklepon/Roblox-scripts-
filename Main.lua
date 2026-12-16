
-- KAI HUB V2 - ESP NPC
-- BY KAI

local Workspace = game:GetService("Workspace")

local enabled = false
local highlights = {}

local function isNPC(model)
    return model:IsA("Model")
        and model:FindFirstChildOfClass("Humanoid")
        and model ~= game.Players.LocalPlayer.Character
end

local function addESP(model)
    if not isNPC(model) or highlights[model] then
        return
    end

    local highlight = Instance.new("Highlight")
    highlight.Name = "KAI_ESP"
    highlight.FillColor = Color3.fromRGB(255, 60, 60)
    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    highlight.Adornee = model
    highlight.Parent = model

    highlights[model] = highlight
end

local function removeESP()
    for model, highlight in pairs(highlights) do
        highlight:Destroy()
        highlights[model] = nil
    end
end

local function setESP(state)
    enabled = state

    if enabled then
        for _, object in ipairs(Workspace:GetDescendants()) do
            if object:IsA("Model") then
                addESP(object)
            end
        end
    else
        removeESP()
    end
end

Workspace.DescendantAdded:Connect(function(object)
    if enabled and object:IsA("Model") then
        task.wait(0.2)
        addESP(object)
    end
end)

-- Aktifkan ESP:
setESP(true)

-- Nonaktifkan ESP:
-- setESP(false)
