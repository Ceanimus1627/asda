local PetRandomizer = {}

function PetRandomizer.Load()
    -- UI
    local Players = game:GetService("Players")
    local player = Players.LocalPlayer
    local PlayerGui = player:WaitForChild("PlayerGui")

    local gui = Instance.new("ScreenGui")
    gui.ResetOnSpawn = false
    gui.Parent = PlayerGui

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 250, 0, 180)
    frame.Position = UDim2.new(0.5, -125, 0.5, -90)
    frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    frame.BorderSizePixel = 0
    frame.Parent = gui

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 35)
    title.Text = "Egg Randomizer ESP"
    title.Font = Enum.Font.SourceSansBold
    title.TextSize = 20
    title.TextColor3 = Color3.new(1, 1, 1)
    title.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    title.Parent = frame

    local status = Instance.new("TextLabel")
    status.Size = UDim2.new(1, 0, 0, 30)
    status.Position = UDim2.new(0, 0, 0, 40)
    status.Text = "No egg selected"
    status.Font = Enum.Font.SourceSans
    status.TextSize = 18
    status.TextColor3 = Color3.fromRGB(200, 200, 200)
    status.BackgroundTransparency = 1
    status.Parent = frame

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.8, 0, 0, 40)
    button.Position = UDim2.new(0.1, 0, 0, 80)
    button.Text = "Randomize Pet"
    button.Font = Enum.Font.SourceSansBold
    button.TextSize = 20
    button.TextColor3 = Color3.new(1, 1, 1)
    button.BackgroundColor3 = Color3.fromRGB(60, 150, 60)
    button.Parent = frame

    -- Example pet data per egg type
    local petList = {
        Bug = {"Caterpillar", "Ladybug", "Dragonfly"},
        Bee = {"Worker Bee", "Queen Bee", "Bumblebee"},
        Epic = {"Phoenix", "Unicorn", "Crystal Dragon"}
    }

    -- Function to randomize
    local function randomizePet(eggType)
        if petList[eggType] then
            local pets = petList[eggType]
            local pet = pets[math.random(1, #pets)]
            status.Text = "Pet: " .. pet
        else
            status.Text = "Unknown egg type!"
        end
    end

    -- Button click
    button.MouseButton1Click:Connect(function()
        -- Example: Replace "Bug" with the detected egg type from ESP
        randomizePet("Bug")
    end)

    print("[PetRandomizer] UI loaded")
end

return PetRandomizer
