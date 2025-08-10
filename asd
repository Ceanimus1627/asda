local PetRandomizer = {}

-- Egg type → { {PetName, Chance}, ... }
local EggPools = {
    ["Common Egg"] = {
        {"Golden Lab", 33.33}, {"Dog", 33.33}, {"Bunny", 33.33}
    },
    ["Uncommon Egg"] = {
        {"Black Bunny", 25}, {"Chicken", 25}, {"Cat", 25}, {"Deer", 25}
    },
    ["Rare Egg"] = {
        {"Orange Tabby", 33.33}, {"Spotted Deer", 25}, {"Pig", 16.67}, {"Rooster", 16.67}, {"Monkey", 8.33}
    },
    ["Legendary Egg"] = {
        {"Cow", 42.55}, {"Silver Monkey", 42.55}, {"Sea Otter", 10.64}, {"Turtle", 2.13}, {"Polar Bear", 2.13}
    },
    ["Mythical Egg"] = {
        {"Grey Mouse", 35.71}, {"Brown Mouse", 26.79}, {"Squirrel", 26.79}, {"Red Giant Ant", 8.93}, {"Red Fox", 1.79}
    },
    ["Bug Egg"] = {
        {"Snail", 40}, {"Giant Ant", 30}, {"Caterpillar", 25}, {"Praying Mantis", 4}, {"Dragonfly", 1}
    },
    ["Night Egg"] = {
        {"Hedgehog", 47}, {"Mole", 23.5}, {"Frog", 17.63}, {"Echo Frog", 8.23}, {"Night Owl", 3.53}, {"Raccoon", 0.12}
    },
    ["Bee Egg"] = {
        {"Bee", 65}, {"Honey Bee", 25}, {"Bear Bee", 5}, {"Petal Bee", 4}, {"Queen Bee", 1}
    },
    ["Anti Bee Egg"] = {
        {"Wasp", 55}, {"Tarantula Hawk", 30}, {"Moth", 13.75}, {"Butterfly", 1}, {"Disco Bee", 0.25}
    },
    ["Common Summer Egg"] = {
        {"Starfish", 50}, {"Seagull", 25}, {"Crab", 25}
    },
    ["Rare Summer Egg"] = {
        {"Flamingo", 30}, {"Toucan", 25}, {"Sea Turtle", 20}, {"Orangutan", 15}, {"Seal", 10}
    },
    ["Paradise Egg"] = {
        {"Ostrich", 40}, {"Peacock", 30}, {"Capybara", 21}, {"Scarlet Macaw", 8}, {"Mimic Octopus", 1}
    },
    ["Dinosaur Egg"] = {
        {"Raptor", 35}, {"Triceratops", 32.5}, {"Stegosaurus", 28}, {"Pterodactyl", 3}, {"Brontosaurus", 1}, {"T-Rex", 0.5}
    },
    ["Primal Egg"] = {
        {"Parasaurolophus", 35}, {"Iguanodon", 32.5}, {"Pachycephalosaurus", 28}, {"Dilophosaurus", 3}, {"Ankylosaurus", 1}, {"Spinosaurus", 0.5}
    },
    ["Zen Egg"] = {
        {"Shiba Inu", 40}, {"Nihonzaru", 31}, {"Tanuki", 20.82}, {"Tanchozuru", 4.6}, {"Kappa", 3.5}, {"Kitsune", 0.08}
    },
    ["Gourmet Egg"] = {
        {"Bagel Bunny", 50}, {"Pancake Mole", 38}, {"Sushi Bear", 7}, {"Spaghetti Sloth", 4}, {"French Fry Ferret", 1}
    },
}

-- Function: Pick pet based on weighted chance
local function choosePet(pool)
    local roll = math.random() * 100
    local cumulative = 0
    for _, entry in ipairs(pool) do
        local petName, chance = entry[1], entry[2]
        cumulative = cumulative + chance
        if roll <= cumulative then
            return petName
        end
    end
    return pool[#pool][1]
end

-- Add visual label above egg
local function addBillboard(egg, petName)
    if egg:FindFirstChild("PetESP") then return end

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "PetESP"
    billboard.Size = UDim2.new(0, 200, 0, 50)
    billboard.Adornee = egg:FindFirstChildWhichIsA("BasePart") or egg
    billboard.AlwaysOnTop = true

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = "Inside: " .. petName
    label.TextColor3 = Color3.fromRGB(255, 255, 0)
    label.TextScaled = true
    label.Font = Enum.Font.SourceSansBold
    label.Parent = billboard

    billboard.Parent = egg
end

function PetRandomizer.Load()
    print("[PetRandomizer] Visual egg preview started!")
    math.randomseed(tick())

    local function processEgg(egg)
        local eggTypeVal = egg:FindFirstChild("EggType")
        if eggTypeVal and EggPools[eggTypeVal.Value] then
            local petName = choosePet(EggPools[eggTypeVal.Value])
            addBillboard(egg, petName)
            egg.AncestryChanged:Connect(function(_, parent)
                if not parent then
                    print("[PetRandomizer] Egg hatched: " .. petName)
                end
            end)
        end
    end

    -- Watch existing eggs
    for _, egg in ipairs(workspace:GetDescendants()) do
        if egg.Name:find("Egg") and egg:IsA("Model") then
            processEgg(egg)
        end
    end

    -- Watch for new eggs
    workspace.DescendantAdded:Connect(function(obj)
        if obj.Name:find("Egg") and obj:IsA("Model") then
            processEgg(obj)
        end
    end)
end

return PetRandomizer
