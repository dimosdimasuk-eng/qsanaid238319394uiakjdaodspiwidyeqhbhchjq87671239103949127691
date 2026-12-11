local PlaceId = game.PlaceId
if PlaceId ~= 102871156420149 then
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "Terminator1 Hub",
        Text = "Only The Lost Front",
        Duration = 5,
    })
    task.wait(1)
    game:GetService("Players").LocalPlayer:Kick("Only The Lost Front")
    return
end
if not game:IsLoaded() then
    game.Loaded:Wait()
end
local player = game.Players.LocalPlayer
local mouse = player:GetMouse()
local input = game:GetService("UserInputService")
local run = game:GetService("RunService")
local tween = game:GetService("TweenService")
local tweeninfo = TweenInfo.new
local PlayersService = game:GetService("Players")
local WorkspaceService = game:GetService("Workspace")
local LightingService = game:GetService("Lighting")
local GuiService = game:GetService("GuiService")
local CoreGuiService = game:GetService("CoreGui")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = PlayersService.LocalPlayer
local ReplicatedStorageService = game:GetService("ReplicatedStorage")
local CurrentLang = "English"
local Locales = {
    ["English"] = {
        ["Main"] = "Main", ["ESP"] = "ESP", ["Combat"] = "Combat", ["Settings"] = "Settings",
        ["AntiAFK"] = "Anti AFK", ["NoFog"] = "No Fog", ["AutoPickup"] = "Auto Pickup Ammo",
        ["CustomFOV"] = "Custom FOV", ["Enable"] = "Enable", ["TeamCheck"] = "Team Check",
        ["Box"] = "Box", ["Glow"] = "Glow", ["Skeleton"] = "Skeleton", ["Tracers"] = "Tracers",
        ["Nickname"] = "Nickname", ["Distance"] = "Distance", ["Health"] = "Health",
        ["Style"] = "Style", ["FontStyle"] = "Font Style", ["MaxDistance"] = "Max Distance",
        ["FPVDrone"] = "FPV Drone", ["Role"] = "Select your team need!", ["MySide"] = "My side",
        ["Flip"] = "Flip", ["AimKey"] = "Aim bind", ["AimMode"] = "Aim mode",
        ["FOV"] = "FOV", ["Smoothness"] = "Smoothness", ["Bone"] = "Bone",
        ["Target"] = "Target", ["WallCheck"] = "Wall Check", ["Menu"] = "Menu", ["MenuKey"] = "Open/close",
        ["Profile"] = "Profile", ["ShowAvatar"] = "Show avatar", ["ShowName"] = "Show name",
        ["ShowFPS"] = "Show FPS", ["ShowID"] = "Show ID", ["ShowUsername"] = "Show @username",
        ["Unload"] = "Unload", ["Language"] = "Language", ["Info"] = "Information:",
        ["Discord"] = "Discord Server", ["Version"] = "Version: 5.0", ["Created"] = "Created in Ukraine",
        ["RefreshESP"] = "refresh esp", ["GlowTransp"] = "Glow transparency",
        ["SkeletonColor"] = "Skeleton color", ["TracerColor"] = "Tracer color",
        ["TracerOrigin"] = "Tracer origin", ["AimFOVColor"] = "Colour picker",
        ["Silent"] = "Silent Aim", ["Preview:"] = "Preview:"
    },
    ["Russian"] = {
        ["Main"] = "Главное", ["ESP"] = "Визуалы", ["Combat"] = "Комбат", ["Settings"] = "Настройки",
        ["AntiAFK"] = "Анти АФК", ["NoFog"] = "Убрать туман", ["AutoPickup"] = "Авто подбор патронов",
        ["CustomFOV"] = "Свой FOV", ["Enable"] = "Включить", ["TeamCheck"] = "Проверка команды",
        ["Box"] = "Квадраты", ["Glow"] = "Свечение", ["Skeleton"] = "Скелет", ["Tracers"] = "Линии",
        ["Nickname"] = "Никнейм", ["Distance"] = "Дистанция", ["Health"] = "Здоровье",
        ["Style"] = "Стиль", ["FontStyle"] = "Стиль шрифта", ["MaxDistance"] = "Макс. дистанция",
        ["FPVDrone"] = "FPV Дроны", ["Role"] = "Выберите свою сторону!", ["MySide"] = "Моя сторона",
        ["Flip"] = "Поменять цвета", ["AimKey"] = "Бинд аима", ["AimMode"] = "Режим аима",
        ["FOV"] = "Радиус", ["Smoothness"] = "Плавность", ["Bone"] = "Кость",
        ["Target"] = "Цель", ["WallCheck"] = "Проверка стен", ["Menu"] = "МенюЖ", ["MenuKey"] = "Открыть/закрыть",
        ["Profile"] = "Профиль:", ["ShowAvatar"] = "Показывать аву", ["ShowName"] = "Показывать ник",
        ["ShowFPS"] = "Показывать FPS", ["ShowID"] = "Показывать ID", ["ShowUsername"] = "Показывать @юзер",
        ["Unload"] = "Выгрузить", ["Language"] = "Язык:", ["Info"] = "Информация:",
        ["Discord"] = "Дискорд Сервер", ["Version"] = "Версия: 5.0", ["Created"] = "Создано в Украине",
        ["RefreshESP"] = "обновить esp", ["GlowTransp"] = "Прозрачность свечения",
        ["SkeletonColor"] = "Цвет скелета", ["TracerColor"] = "Цвет линий",
        ["TracerOrigin"] = "Начало линий", ["AimFOVColor"] = "Цвет круга аима",
        ["Silent"] = "Silent Aim", ["Preview:"] = "Предпросмотр:"
    },
    ["Ukrainian"] = {
        ["Main"] = "Головне", ["ESP"] = "Візуали", ["Combat"] = "Комбат", ["Settings"] = "Налаштування",
        ["AntiAFK"] = "Анти АФК", ["NoFog"] = "Прибрати туман", ["AutoPickup"] = "Авто підбір патронів",
        ["CustomFOV"] = "Свій FOV", ["Enable"] = "Увімкнути", ["TeamCheck"] = "Перевірка команди",
        ["Box"] = "Квадрати", ["Glow"] = "Світіння", ["Skeleton"] = "Скелет", ["Tracers"] = "Лінії",
        ["Nickname"] = "Нікнейм", ["Distance"] = "Дистанція", ["Health"] = "Здоров'я",
        ["Style"] = "Стиль", ["FontStyle"] = "Стиль шрифту", ["MaxDistance"] = "Макс. дистанція",
        ["FPVDrone"] = "FPV Дрони", ["Role"] = "Виберіть свою сторону!", ["MySide"] = "Моя сторона",
        ["Flip"] = "Поміняти кольори", ["AimKey"] = "Кнопка аіма", ["AimMode"] = "Режим аіма",
        ["FOV"] = "Радіус", ["Smoothness"] = "Плавність", ["Bone"] = "Кістка",
        ["Target"] = "Ціль", ["WallCheck"] = "Перевірка стін", ["Menu:"] = "Меню:", ["MenuKey"] = "Відкрити/закрити",
        ["Profile"] = "Профіль:", ["ShowAvatar"] = "Показувати аву", ["ShowName"] = "Показувати нік",
        ["ShowFPS"] = "Показувати FPS", ["ShowID"] = "Показувати ID", ["ShowUsername"] = "Показувати @юзер",
        ["Unload"] = "Вивантажити", ["Language"] = "Мова:", ["Info"] = "Інформація:",
        ["Discord"] = "Діскорд Сервер", ["Version"] = "Версія: 5.0", ["Created"] = "Створено в Україні",
        ["RefreshESP"] = "оновити esp", ["GlowTransp"] = "Прозорість світіння",
        ["SkeletonColor"] = "Колір скелета", ["TracerColor"] = "Колір ліній",
        ["TracerOrigin"] = "Початок ліній", ["AimFOVColor"] = "Колір кола аіма",
        ["Silent"] = "Silent Aim", ["Preview:"] = "Перегляд:"
    }
}
local LocalizedObjects = {}
local function RegisterLocal(obj, key)
    if not LocalizedObjects[key] then LocalizedObjects[key] = {} end
    table.insert(LocalizedObjects[key], obj)
end
local function UpdateLanguage()
    local dict = Locales[CurrentLang] or Locales["English"]
    for key, objs in pairs(LocalizedObjects) do
        if dict[key] then
            for _, obj in ipairs(objs) do
                pcall(function()
                    if obj and obj.Parent then
                        obj.Text = dict[key]
                    end
                end)
            end
        end
    end
end
local utility = {}
local objects = {}
local themes = {
    NotToggledColor =  Color3.fromRGB(255, 100, 89),
    Background = Color3.fromRGB(25,25,25),
    Glow = Color3.fromRGB(0,0,0),
    Accent = Color3.fromRGB(255, 113, 51),
    LightContrast = Color3.fromRGB(40,40,40),
    DarkContrast = Color3.fromRGB(30,30,30),
    TextColor = Color3.fromRGB(255, 255, 255),
    ButtonColor = Color3.fromRGB(255, 113, 51),
    ToggledColor = Color3.fromRGB(0, 200, 90),
    SliderColor = Color3.fromRGB(255, 255, 255),
    TopBarColor = Color3.fromRGB(35,35,35),
}
do
    function utility:Create(instance, properties, children)
        local object = Instance.new(instance)
        for i, v in pairs(properties or {}) do
            object[i] = v
            if typeof(v) == "Color3" then
                local theme = utility:Find(themes, v)
                if theme then
                    objects[theme] = objects[theme] or {}
                    objects[theme][i] = objects[theme][i] or setmetatable({}, {_mode = "k"})
                    table.insert(objects[theme][i], object)
                end
            end
        end
        for i, module in pairs(children or {}) do
            module.Parent = object
        end
        return object
    end
    function utility:Tween(instance, properties, duration, ...)
        tween:Create(instance, tweeninfo(duration, ...), properties):Play()
    end
    function utility:Wait()
        run.RenderStepped:Wait()
        return true
    end
    function utility:Find(table, value)
        for i, v in pairs(table) do
            if v == value then return i end
        end
    end
    function utility:Sort(pattern, values)
        local new = {}
        pattern = pattern:lower()
        if pattern == "" then return values end
        for i, value in pairs(values) do
            if tostring(value):lower():find(pattern) then
                table.insert(new, value)
            end
        end
        return new
    end
    function utility:Pop(object, shrink)
        local clone = object:Clone()
        clone.AnchorPoint = Vector2.new(0.5, 0.5)
        clone.Size = clone.Size - UDim2.new(0, shrink, 0, shrink)
        clone.Position = UDim2.new(0.5, 0, 0.5, 0)
        clone.Parent = object
        clone:ClearAllChildren()
        object.ImageTransparency = 1
        utility:Tween(clone, {Size = object.Size}, 0.2)
        spawn(function()
            wait(0.2)
            object.ImageTransparency = 0
            clone:Destroy()
        end)
        return clone
    end
    function utility:InitializeKeybind()
        self.keybinds = {}
        self.ended = {}
        input.InputBegan:Connect(function(key)
            if self.keybinds[key.KeyCode] then
                for i, bind in pairs(self.keybinds[key.KeyCode]) do bind() end
            end
        end)
        input.InputEnded:Connect(function(key)
            if key.UserInputType == Enum.UserInputType.MouseButton1 then
                for i, callback in pairs(self.ended) do callback() end
            end
        end)
    end
    function utility:BindToKey(key, callback)
        self.keybinds[key] = self.keybinds[key] or {}
        table.insert(self.keybinds[key], callback)
        return {
            UnBind = function()
                local list = self.keybinds[key]
                for i = #list, 1, -1 do
                    if list[i] == callback then
                        table.remove(list, i)
                    end
                end
            end
        }
    end
    function utility:KeyPressed()
        local key = input.InputBegan:Wait()
        while key.UserInputType ~= Enum.UserInputType.Keyboard do
            key = input.InputBegan:Wait()
        end
        wait()
        return key
    end
    function utility:DraggingEnabled(frame, parent)
        parent = parent or frame
        local dragging = false
        local dragInput, mousePos, framePos
        frame.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = true
                mousePos = input.Position
                framePos = parent.Position
                input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        dragging = false
                    end
                end)
            end
        end)
        frame.InputChanged:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseMovement then
                dragInput = input
            end
        end)
        input.InputChanged:Connect(function(input)
            if input == dragInput and dragging then
                local delta = input.Position - mousePos
                parent.Position  = UDim2.new(framePos.X.Scale, framePos.X.Offset + delta.X, framePos.Y.Scale, framePos.Y.Offset + delta.Y)
            end
        end)
    end
    function utility:DraggingEnded(callback)
        table.insert(self.ended, callback)
    end
end
local library = {}
local page = {}
local section = {}
do
    library.__index = library
    page.__index = page
    section.__index = section
    function library.new(title)
        local container = utility:Create("ScreenGui", {
            Name = title,
            Parent = game.CoreGui
        }, {
            utility:Create("ImageLabel", {
                Name = "Main",
                BackgroundTransparency = 1,
                Position = UDim2.new(0.25, 0, 0.052435593, 0),
                Size = UDim2.new(0, 511, 0, 390),
                Image = "rbxassetid://4641149554",
                ImageColor3 = themes.Background,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(4, 4, 296, 296)
            }, {
                utility:Create("ImageLabel", {
                    Name = "Glow",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, -15, 0, -15),
                    Size = UDim2.new(1, 30, 1, 30),
                    ZIndex = 0,
                    Image = "rbxassetid://5028857084",
                    ImageColor3 = themes.Glow,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(24, 24, 276, 276)
                }),
                utility:Create("ImageLabel", {
                    Name = "Pages",
                    BackgroundTransparency = 1,
                    ClipsDescendants = true,
                    Position = UDim2.new(0, 0, 0, 38),
                    Size = UDim2.new(0, 126, 1, -38),
                    ZIndex = 3,
                    Image = "rbxassetid://5012534273",
                    ImageColor3 = themes.DarkContrast,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(4, 4, 296, 296)
                }, {
                    utility:Create("ImageLabel", {
                        Name = "HubLogo",
                        Parent = library.pagesContainer,
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2.new(0.5, 1),
                        Position = UDim2.new(0.5, 0, 1, -50),
                        Size = UDim2.new(0,70,0,70),
                        ZIndex = 5,
                        ImageColor3 = Color3.new(1,1,1),
                        Image = "https://www.roblox.com/headshot-thumbnail/image?userId="
                            .. player.UserId
                            .. "&width=150&height=150&format=png",
                    }, {
                        utility:Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
                    }),
                    utility:Create("TextLabel", {
                        Name = "PlayerName",
                        Parent = library.pagesContainer,
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2.new(0.5, 1),
                        Position = UDim2.new(0.5, 0, 1, -30),
                        Size = UDim2.new(1, -10, 0, 14),
                        ZIndex = 6,
                        Font = Enum.Font.GothamBold,
                        Text = player.DisplayName,
                        TextColor3 = themes.TextColor,
                        TextSize = 11,
                        TextXAlignment = Enum.TextXAlignment.Center,
                    }),
                    utility:Create("TextLabel", {
                        Name = "FpsLabel",
                        Parent = library.pagesContainer,
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2.new(0.5, 1),
                        Position = UDim2.new(0.5, 0, 1, -17),
                        Size = UDim2.new(1, -10, 0, 14),
                        ZIndex = 6,
                        Font = Enum.Font.Gotham,
                        Text = "FPS: 0",
                        TextColor3 = themes.TextColor,
                        TextTransparency = 0.3,
                        TextSize = 10,
                        TextXAlignment = Enum.TextXAlignment.Center,
                    }),
                    utility:Create("TextLabel", {
                        Name = "IdLabel",
                        Parent = library.pagesContainer,
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2.new(0.5, 1),
                        Position = UDim2.new(0.5, 0, 1, -20),
                        Size = UDim2.new(1, -10, 0, 12),
                        ZIndex = 6,
                        Font = Enum.Font.Gotham,
                        Text = "ID: " .. tostring(player.UserId),
                        TextColor3 = themes.TextColor,
                        TextTransparency = 0.3,
                        TextSize = 10,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        TextXAlignment = Enum.TextXAlignment.Center,
                    }),
                    utility:Create("TextLabel", {
                        Name = "UserLabel",
                        Parent = library.pagesContainer,
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2.new(0.5, 1),
                        Position = UDim2.new(0.5, 0, 1, -34),
                        Size = UDim2.new(1, -10, 0, 12),
                        ZIndex = 6,
                        Font = Enum.Font.Gotham,
                        Text = "@" .. player.Name,
                        TextColor3 = themes.TextColor,
                        TextTransparency = 0.3,
                        TextSize = 10,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        TextXAlignment = Enum.TextXAlignment.Center,
                    }),
                    utility:Create("ScrollingFrame", {
                        Name = "Pages_Container",
                        Active = true,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 0, 0, 10),
                        Size = UDim2.new(1, 0, 1, -150),
                        CanvasSize = UDim2.new(0, 0, 0, 480),
                        ScrollBarThickness = 5,
                        ScrollBarImageTransparency = 0,
                        ScrollBarImageColor3 = themes.LightContrast
                    }, {
                        utility:Create("UIListLayout", {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, 10)
                        })
                    })
                }),
                utility:Create("ImageLabel", {
                    Name = "TopBar",
                    BackgroundTransparency = 1,
                    ClipsDescendants = true,
                    Size = UDim2.new(1, 0, 0, 38),
                    ZIndex = 5,
                    Image = "rbxassetid://4595286933",
                    ImageColor3 = themes.TopBarColor,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(4, 4, 296, 296)
                }, {
                    utility:Create("TextLabel", {
                        Name = "Title",
                        AnchorPoint = Vector2.new(0, 0.5),
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 12, 0, 19),
                        Size = UDim2.new(1, -46, 0, 16),
                        ZIndex = 5,
                        Font = Enum.Font.GothamBold,
                        Text = title,
                        RichText = true,
                        TextColor3 = themes.TextColor,
                        TextSize = 14,
                        TextXAlignment = Enum.TextXAlignment.Center
                    }),
                })
            })
        })
        utility:InitializeKeybind()
        utility:DraggingEnabled(container.Main.TopBar, container.Main)
        return setmetatable({
            container = container,
            pagesContainer = container.Main.Pages.Pages_Container,
            pages = {}
        }, library)
    end
    function page.new(library, title, icon)
        local button = utility:Create("TextButton", {
            Name = title,
            Parent = library.pagesContainer,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 26),
            ZIndex = 3,
            AutoButtonColor = false,
            Font = Enum.Font.Gotham,
            Text = "",
            TextSize = 14
        }, {
            utility:Create("TextLabel", {
                Name = "Title",
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 40, 0.5, 0),
                Size = UDim2.new(0, 76, 1, 0),
                ZIndex = 3,
                Font = Enum.Font.Gotham,
                Text = title,
                TextColor3 = themes.TextColor,
                TextSize = 12,
                TextTransparency = 0,
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            icon and utility:Create("ImageLabel", {
                Name = "Icon",
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 12, 0.5, 0),
                Size = UDim2.new(0, 16, 0, 16),
                ZIndex = 3,
                Image = "rbxassetid://" .. tostring(icon),
                ImageColor3 = themes.TextColor,
                ImageTransparency = 0,
                ScaleType = Enum.ScaleType.Fit
            }) or {}
        })
        local container = utility:Create("ScrollingFrame", {
            Name = title,
            Parent = library.container.Main,
            Active = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.new(0, 134, 0, 46),
            Size = UDim2.new(1, -142, 1, -56),
            CanvasSize = UDim2.new(0, 0, 0, 0),
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = themes.DarkContrast,
            Visible = false
        })
        utility:Create("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10),
            Parent = container,
        })
        return setmetatable({
            library = library,
            container = container,
            button = button,
            sections = {}
        }, page)
    end
    function section.new(page, title)
        local container = utility:Create("ImageLabel", {
            Name = title,
            Parent = page.container,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, -10, 0, 28),
            ZIndex = 2,
            Image = "rbxassetid://5028857472",
            ImageColor3 = themes.LightContrast,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(4, 4, 296, 296),
            ClipsDescendants = true
        }, {
            utility:Create("Frame", {
                Name = "Container",
                Active = true,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Position = UDim2.new(0, 8, 0, 8),
                Size = UDim2.new(1, -16, 1, -16)
            }, {
                utility:Create("TextLabel", {
                    Name = "Title",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 20),
                    ZIndex = 2,
                    Font = Enum.Font.Gotham,
                    Text =  title,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    TextSize = 14,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextTransparency = 1
                }),
                utility:Create("UIListLayout", {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 4)
                })
            })
        })
        return setmetatable({
            page = page,
            container = container.Container,
            colorpickers = {},
            modules = {},
            binds = {},
            lists = {},
        }, section)
    end
    function library:NewPage(titleKey, icon)
        local title = Locales[CurrentLang][titleKey] or titleKey
        local pageObj = page.new(self, title, icon)
        local button = pageObj.button
        table.insert(self.pages, pageObj)
        button.MouseButton1Click:Connect(function()
            self:SelectPage(pageObj, true)
        end)
        RegisterLocal(button.Title, titleKey)
        return pageObj
    end
    function page:NewSecction(titleKey)
        local title = Locales[CurrentLang][titleKey] or titleKey
        local sectionObj = section.new(self, title)
        table.insert(self.sections, sectionObj)
        RegisterLocal(sectionObj.container.Title, titleKey)
        return sectionObj
    end
    function library:toggle()
        if self.toggling then return end
        self.toggling = true
        local container = self.container.Main
        local topbar = container.TopBar
        if self.position then
            utility:Tween(container, {Size = UDim2.new(0, 511, 0, 428), Position = self.position}, 0.2)
            wait(0.2)
            utility:Tween(topbar, {Size = UDim2.new(1, 0, 0, 38)}, 0.2)
            wait(0.2)
            container.ClipsDescendants = false
            self.position = nil
        else
            self.position = container.Position
            container.ClipsDescendants = true
            utility:Tween(topbar, {Size = UDim2.new(1, 0, 1, 0)}, 0.2)
            wait(0.2)
            utility:Tween(container, {Size = UDim2.new(0, 511, 0, 0), Position = self.position + UDim2.new(0, 0, 0, 428)}, 0.2)
            wait(0.2)
        end
        self.toggling = false
    end
    function library:Notify(title, text, callback)
        if self.activeNotification then
            self.activeNotification = self.activeNotification()
        end
        local notification = utility:Create("ImageLabel", {
            Name = "Notification",
            Parent = self.container,
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 200, 0, 60),
            Image = "rbxassetid://5028857472",
            ImageColor3 = themes.Background,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(4, 4, 296, 296),
            ZIndex = 3,
            ClipsDescendants = true
        }, {
            utility:Create("ImageLabel", {
                Name = "Flash",
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = 1,
                Image = "rbxassetid://4641149554",
                ImageColor3 = themes.TextColor,
                ZIndex = 5
            }),
            utility:Create("ImageLabel", {
                Name = "Glow",
                BackgroundTransparency = 1,
                Position = UDim2.new(0, -15, 0, -15),
                Size = UDim2.new(1, 30, 1, 30),
                ZIndex = 2,
                Image = "rbxassetid://5028857084",
                ImageColor3 = themes.Glow,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(24, 24, 276, 276)
            }),
            utility:Create("TextLabel", {
                Name = "Title",
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 10, 0, 8),
                Size = UDim2.new(1, -40, 0, 16),
                ZIndex = 4,
                Font = Enum.Font.GothamSemibold,
                TextColor3 = themes.TextColor,
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            utility:Create("TextLabel", {
                Name = "Text",
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 10, 1, -24),
                Size = UDim2.new(1, -40, 0, 16),
                ZIndex = 4,
                Font = Enum.Font.Gotham,
                TextColor3 = themes.TextColor,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            utility:Create("ImageButton", {
                Name = "Accept",
                BackgroundTransparency = 1,
                Position = UDim2.new(1, -26, 0, 8),
                Size = UDim2.new(0, 16, 0, 16),
                Image = "rbxassetid://5012538259",
                ImageColor3 = themes.TextColor,
                ZIndex = 4
            }),
            utility:Create("ImageButton", {
                Name = "Decline",
                BackgroundTransparency = 1,
                Position = UDim2.new(1, -26, 1, -24),
                Size = UDim2.new(0, 16, 0, 16),
                Image = "rbxassetid://5012538583",
                ImageColor3 = themes.TextColor,
                ZIndex = 4
            })
        })
        utility:DraggingEnabled(notification)
        title = title or "Notification"
        text = text or ""
        notification.Title.Text = title
        notification.Text.Text = text
        local padding = 10
        local textSize = game:GetService("TextService"):GetTextSize(text, 12, Enum.Font.Gotham, Vector2.new(math.huge, 16))
        notification.Position = library.lastNotification or UDim2.new(0, padding, 1, -(notification.AbsoluteSize.Y + padding))
        notification.Size = UDim2.new(0, 0, 0, 60)
        utility:Tween(notification, {Size = UDim2.new(0, textSize.X + 70, 0, 60)}, 0.2)
        wait(0.2)
        notification.ClipsDescendants = false
        utility:Tween(notification.Flash, {Size = UDim2.new(0, 0, 0, 60), Position = UDim2.new(1, 0, 0, 0)}, 0.2)
        local active = true
        local close = function()
            if not active then return end
            active = false
            notification.ClipsDescendants = true
            library.lastNotification = notification.Position
            notification.Flash.Position = UDim2.new(0, 0, 0, 0)
            utility:Tween(notification.Flash, {Size = UDim2.new(1, 0, 1, 0)}, 0.2)
            wait(0.2)
            utility:Tween(notification, {Size = UDim2.new(0, 0, 0, 60), Position = notification.Position + UDim2.new(0, textSize.X + 70, 0, 0)}, 0.2)
            wait(0.2)
            notification:Destroy()
        end
        self.activeNotification = close
        notification.Accept.MouseButton1Click:Connect(function()
            if not active then return end
            if callback then callback(true) end
            close()
        end)
        notification.Decline.MouseButton1Click:Connect(function()
            if not active then return end
            if callback then callback(false) end
            close()
        end)
    end
    function section:Button(titleKey, callback)
        local title = Locales[CurrentLang][titleKey] or titleKey
        local button = utility:Create("ImageButton", {
            Name = "Button",
            Parent = self.container,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 30),
            ZIndex = 2,
            Image = "rbxassetid://5028857472",
            ImageColor3 = themes.ButtonColor,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(2, 2, 298, 298)
        }, {
            utility:Create("TextLabel", {
                Name = "Title",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                ZIndex = 3,
                Font = Enum.Font.Gotham,
                Text = title,
                TextColor3 = themes.TextColor,
                TextSize = 12,
                TextTransparency = 0.1
            })
        })
        table.insert(self.modules, button)
        RegisterLocal(button.Title, titleKey)
        local text = button.Title
        local debounce
        button.MouseButton1Click:Connect(function()
            if debounce then return end
            utility:Pop(button, 10)
            debounce = true
            text.TextSize = 0
            utility:Tween(button.Title, {TextSize = 14}, 0.2)
            wait(0.2)
            utility:Tween(button.Title, {TextSize = 12}, 0.2)
            if callback then
                callback(function(...) self:updateButton(button, ...) end)
            end
            debounce = false
        end)
        return button
    end
    function section:Toggle(titleKey, default, callback)
        local title = Locales[CurrentLang][titleKey] or titleKey
        local sec = self
        local toggle = utility:Create("ImageButton", {
            Name = "Toggle",
            Parent = self.container,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 30),
            ZIndex = 2,
            Image = "rbxassetid://5028857472",
            ImageColor3 = themes.DarkContrast,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(2, 2, 298, 298)
        },{
            utility:Create("TextLabel", {
                Name = "Title",
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 10, 0.5, 1),
                Size = UDim2.new(0.5, 0, 1, 0),
                ZIndex = 3,
                Font = Enum.Font.Gotham,
                Text = title,
                TextColor3 = themes.TextColor,
                TextSize = 12,
                TextTransparency = 0.1,
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            utility:Create("ImageLabel", {
                Name = "Button",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Position = UDim2.new(1, -50, 0.5, -8),
                Size = UDim2.new(0, 40, 0, 16),
                ZIndex = 2,
                Image = "rbxassetid://5028857472",
                ImageColor3 = themes.LightContrast,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(2, 2, 298, 298)
            }, {
                utility:Create("ImageLabel", {
                    Name = "Frame",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 2, 0.5, -6),
                    Size = UDim2.new(1, -22, 1, -4),
                    ZIndex = 2,
                    Image = "rbxassetid://5028857472",
                    ImageColor3 = themes.TextColor,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(2, 2, 298, 298)
                })
            })
        })
        table.insert(self.modules, toggle)
        RegisterLocal(toggle.Title, titleKey)
        local active = default
        self:updateToggle(toggle, nil, active)
        toggle.MouseButton1Click:Connect(function()
            active = not active
            self:updateToggle(toggle, nil, active)
            if callback then
                callback(active, function(...) self:updateToggle(toggle, ...) end)
            end
        end)
        local togglefunc = {}
        function togglefunc:Set(bool)
            active = bool
            sec:updateToggle(toggle, nil, active)
            if callback then
                callback(active, function(...) sec:updateToggle(toggle, ...) end)
            end
        end
        togglefunc.Value = active
        return togglefunc, toggle
    end
    function section:Keybind(titleKey, default, callback, changedCallback)
        local title = Locales[CurrentLang][titleKey] or titleKey
        local keybind = utility:Create("ImageButton", {
            Name = "Keybind",
            Parent = self.container,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 30),
            ZIndex = 2,
            Image = "rbxassetid://5028857472",
            ImageColor3 = themes.DarkContrast,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(2, 2, 298, 298)
        }, {
            utility:Create("TextLabel", {
                Name = "Title",
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 10, 0.5, 1),
                Size = UDim2.new(1, 0, 1, 0),
                ZIndex = 3,
                Font = Enum.Font.Gotham,
                Text = title,
                TextColor3 = themes.TextColor,
                TextSize = 12,
                TextTransparency = 0.1,
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            utility:Create("ImageLabel", {
                Name = "Button",
                BackgroundTransparency = 1,
                Position = UDim2.new(1, -110, 0.5, -8),
                Size = UDim2.new(0, 100, 0, 16),
                ZIndex = 2,
                Image = "rbxassetid://5028857472",
                ImageColor3 = themes.LightContrast,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(2, 2, 298, 298)
            }, {
                utility:Create("TextLabel", {
                    Name = "Text",
                    BackgroundTransparency = 1,
                    ClipsDescendants = true,
                    Size = UDim2.new(1, 0, 1, 0),
                    ZIndex = 3,
                    Font = Enum.Font.GothamSemibold,
                    Text = default and default.Name or "None",
                    TextColor3 = themes.TextColor,
                    TextSize = 11
                })
            })
        })
        table.insert(self.modules, keybind)
        RegisterLocal(keybind.Title, titleKey)
        local text = keybind.Button.Text
        local button = keybind.Button
        local animate = function()
            if button.ImageTransparency == 0 then utility:Pop(button, 10) end
        end
        self.binds[keybind] = {callback = function()
            animate()
            if callback then callback(function(...) self:updateKeybind(keybind, ...) end) end
        end}
        if default and callback then
            self:updateKeybind(keybind, nil, default)
        end
        keybind.MouseButton1Click:Connect(function()
            animate()
            local bind = self.binds[keybind]
            if bind.listening then return end
            bind.listening = true
            local oldKey = bind.key
            self:updateKeybind(keybind)
            text.Text = "..."
            local key = utility:KeyPressed()
            bind.listening = false
            if key.KeyCode == Enum.KeyCode.Escape then
                self:updateKeybind(keybind, nil, oldKey)
            else
                self:updateKeybind(keybind, nil, key.KeyCode)
                if changedCallback then
                    changedCallback(key, function(...) self:updateKeybind(keybind, ...) end)
                end
            end
            animate()
        end)
        return keybind
    end
    function section:Slider(titleKey, min, default, max, callback)
        local title = Locales[CurrentLang][titleKey] or titleKey
        local sel = self
        local slider = utility:Create("ImageButton", {
            Name = "Slider",
            Parent = self.container,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.new(0.292817682, 0, 0.299145311, 0),
            Size = UDim2.new(1, 0, 0, 50),
            ZIndex = 2,
            Image = "rbxassetid://5028857472",
            ImageColor3 = themes.DarkContrast,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(2, 2, 298, 298)
        }, {
            utility:Create("TextLabel", {
                Name = "Title",
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 10, 0, 6),
                Size = UDim2.new(0.5, 0, 0, 16),
                ZIndex = 3,
                Font = Enum.Font.Gotham,
                Text = title,
                TextColor3 = themes.TextColor,
                TextSize = 12,
                TextTransparency = 0.1,
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            utility:Create("TextBox", {
                Name = "TextBox",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Position = UDim2.new(1, -30, 0, 6),
                Size = UDim2.new(0, 20, 0, 16),
                ZIndex = 3,
                Font = Enum.Font.GothamSemibold,
                Text = default or min,
                TextColor3 = themes.TextColor,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Right
            }),
            utility:Create("TextLabel", {
                Name = "Slider",
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 10, 0, 28),
                Size = UDim2.new(1, -20, 0, 16),
                ZIndex = 3,
                Text = "",
            }, {
                utility:Create("ImageLabel", {
                    Name = "Bar",
                    AnchorPoint = Vector2.new(0, 0.5),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 0, 0.5, 0),
                    Size = UDim2.new(1, 0, 0, 4),
                    ZIndex = 3,
                    Image = "rbxassetid://5028857472",
                    ImageColor3 = themes.LightContrast,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(2, 2, 298, 298)
                }, {
                    utility:Create("ImageLabel", {
                        Name = "Fill",
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0.8, 0, 1, 0),
                        ZIndex = 3,
                        Image = "rbxassetid://5028857472",
                        ImageColor3 = themes.TextColor,
                        ScaleType = Enum.ScaleType.Slice,
                        SliceCenter = Rect.new(2, 2, 298, 298)
                    }, {
                        utility:Create("ImageLabel", {
                            Name = "Circle",
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            BackgroundTransparency = 1,
                            ImageTransparency = 1,
                            ImageColor3 = themes.TextColor,
                            Position = UDim2.new(1, 0, 0.5, 0),
                            Size = UDim2.new(0, 10, 0, 10),
                            ZIndex = 3,
                            Image = "rbxassetid://4608020054"
                        })
                    })
                })
            })
        })
        table.insert(self.modules, slider)
        RegisterLocal(slider.Title, titleKey)
        local allowed = {[""] = true, ["-"] = true}
        local textbox = slider.TextBox
        local circle = slider.Slider.Bar.Fill.Circle
        local value = default or min
        local dragging, last
        local cb = function(v)
            if callback then
                callback(v, function(...) self:updateSlider(slider, ...) end)
            end
        end
        self:updateSlider(slider, nil, value, min, max)
        utility:DraggingEnded(function() dragging = false end)
        slider.MouseButton1Down:Connect(function()
            dragging = true
            while dragging do
                utility:Tween(circle, {ImageTransparency = 0}, 0.1)
                value = self:updateSlider(slider, nil, nil, min, max, value)
                cb(value)
                utility:Wait()
            end
            wait(0.5)
            utility:Tween(circle, {ImageTransparency = 1}, 0.2)
        end)
        textbox.FocusLost:Connect(function()
            if not tonumber(textbox.Text) then
                value = self:updateSlider(slider, nil, default or min, min, max)
                cb(value)
            end
        end)
        textbox:GetPropertyChangedSignal("Text"):Connect(function()
            local text = textbox.Text
            if not allowed[text] and not tonumber(text) then
                textbox.Text = text:sub(1, #text - 1)
            elseif not allowed[text] then
                value = self:updateSlider(slider, nil, tonumber(text) or value, min, max)
                cb(value)
            end
        end)
        local sliderfunc = {}
        function sliderfunc:Set(newva)
            local text = tonumber(newva)
            if not allowed[text] and not tonumber(text) then
                textbox.Text = text:sub(1, #text - 1)
            elseif not allowed[text] then
                value = sel:updateSlider(slider, nil, tonumber(text) or value, min, max)
                cb(value)
            end
        end
        sliderfunc.Value = value
        return sliderfunc, slider
    end
    function section:Dropdown(titleKey, list, callback)
        local title = Locales[CurrentLang][titleKey] or titleKey
        local dropdown = utility:Create("Frame", {
            Name = "Dropdown",
            Parent = self.container,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 30),
            ClipsDescendants = true
        }, {
            utility:Create("UIListLayout", {
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 4)
            }),
            utility:Create("ImageLabel", {
                Name = "Search",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, 30),
                ZIndex = 2,
                Image = "rbxassetid://5028857472",
                ImageColor3 = themes.DarkContrast,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(2, 2, 298, 298)
            }, {
                utility:Create("TextBox", {
                    Name = "TextBox",
                    AnchorPoint = Vector2.new(0, 0.5),
                    BackgroundTransparency = 1,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Position = UDim2.new(0, 10, 0.5, 1),
                    Size = UDim2.new(1, -42, 1, 0),
                    ZIndex = 3,
                    Font = Enum.Font.Gotham,
                    Text = title,
                    TextColor3 = themes.TextColor,
                    TextSize = 12,
                    TextTransparency = 0.1,
                    TextXAlignment = Enum.TextXAlignment.Left
                }),
                utility:Create("ImageButton", {
                    Name = "Button",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Position = UDim2.new(1, -28, 0.5, -9),
                    Size = UDim2.new(0, 18, 0, 18),
                    ZIndex = 3,
                    Image = "rbxassetid://5012539403",
                    ImageColor3 = themes.TextColor,
                    SliceCenter = Rect.new(2, 2, 298, 298)
                })
            }),
            utility:Create("ImageLabel", {
                Name = "List",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 1, -34),
                ZIndex = 2,
                Image = "rbxassetid://5028857472",
                ImageColor3 = themes.Background,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(2, 2, 298, 298)
            }, {
                utility:Create("ScrollingFrame", {
                    Name = "Frame",
                    Active = true,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Position = UDim2.new(0, 4, 0, 4),
                    Size = UDim2.new(1, -8, 1, -8),
                    CanvasPosition = Vector2.new(0, 28),
                    CanvasSize = UDim2.new(0, 0, 0, 120),
                    ZIndex = 2,
                    ScrollBarThickness = 3,
                    ScrollBarImageColor3 = themes.DarkContrast
                }, {
                    utility:Create("UIListLayout", {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 4)
                    })
                })
            })
        })
        table.insert(self.modules, dropdown)
        RegisterLocal(dropdown.Search.TextBox, titleKey)
        local search = dropdown.Search
        local focused
        list = list or {}
        search.Button.MouseButton1Click:Connect(function()
            if search.Button.Rotation == 0 then
                self:updateDropdown(dropdown, nil, list, callback)
            else
                self:updateDropdown(dropdown, nil, nil, callback)
            end
        end)
        search.TextBox.Focused:Connect(function()
            if search.Button.Rotation == 0 then
                self:updateDropdown(dropdown, nil, list, callback)
            end
            focused = true
        end)
        search.TextBox.FocusLost:Connect(function()
            focused = false
            wait(0.2)
            if search.TextBox.Text == "" then
                search.TextBox.Text = Locales[CurrentLang][titleKey] or titleKey
                self:updateDropdown(dropdown, nil, nil, callback)
            end
        end)
        search.TextBox:GetPropertyChangedSignal("Text"):Connect(function()
            if focused then
                local filtered = utility:Sort(search.TextBox.Text, list)
                filtered = #filtered ~= 0 and filtered
                self:updateDropdown(dropdown, nil, filtered, callback)
            end
        end)
        local ddfunc = {}
        ddfunc.Value = title
        return ddfunc, dropdown
    end
    function section:ColorPicker(titleKey, default, callback)
        local title = Locales[CurrentLang][titleKey] or titleKey
        local colorpicker = utility:Create("ImageButton", {
            Name = "ColorPicker",
            Parent = self.container,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 30),
            ZIndex = 2,
            Image = "rbxassetid://5028857472",
            ImageColor3 = themes.DarkContrast,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(2, 2, 298, 298)
        },{
            utility:Create("TextLabel", {
                Name = "Title",
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 10, 0.5, 1),
                Size = UDim2.new(0.5, 0, 1, 0),
                ZIndex = 3,
                Font = Enum.Font.Gotham,
                Text = title,
                TextColor3 = themes.TextColor,
                TextSize = 12,
                TextTransparency = 0.1,
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            utility:Create("ImageButton", {
                Name = "Button",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Position = UDim2.new(1, -50, 0.5, -7),
                Size = UDim2.new(0, 40, 0, 14),
                ZIndex = 2,
                Image = "rbxassetid://5028857472",
                ImageColor3 = Color3.fromRGB(255, 255, 255),
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(2, 2, 298, 298)
            })
        })
        local tab = utility:Create("ImageLabel", {
            Name = "ColorPicker",
            Parent = self.page.library.container,
            BackgroundTransparency = 1,
            Position = UDim2.new(0.75, 0, 0.4, 0),
            Selectable = true,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.new(0, 162, 0, 169),
            Image = "rbxassetid://5028857472",
            ImageColor3 = themes.Background,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(2, 2, 298, 298),
            Visible = false,
        }, {
            utility:Create("ImageLabel", {
                Name = "Glow",
                BackgroundTransparency = 1,
                Position = UDim2.new(0, -15, 0, -15),
                Size = UDim2.new(1, 30, 1, 30),
                ZIndex = 0,
                Image = "rbxassetid://5028857084",
                ImageColor3 = themes.Glow,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(22, 22, 278, 278)
            }),
            utility:Create("TextLabel", {
                Name = "Title",
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 10, 0, 8),
                Size = UDim2.new(1, -40, 0, 16),
                ZIndex = 2,
                Font = Enum.Font.GothamSemibold,
                Text = title,
                TextColor3 = themes.TextColor,
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            utility:Create("ImageButton", {
                Name = "Close",
                BackgroundTransparency = 1,
                Position = UDim2.new(1, -26, 0, 8),
                Size = UDim2.new(0, 16, 0, 16),
                ZIndex = 2,
                Image = "rbxassetid://5012538583",
                ImageColor3 = themes.TextColor
            }),
            utility:Create("Frame", {
                Name = "Container",
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 8, 0, 32),
                Size = UDim2.new(1, -18, 1, -40)
            }, {
                utility:Create("UIListLayout", {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 6)
                }),
                utility:Create("ImageButton", {
                    Name = "Canvas",
                    BackgroundTransparency = 1,
                    BorderColor3 = themes.LightContrast,
                    Size = UDim2.new(1, 0, 0, 60),
                    AutoButtonColor = false,
                    Image = "rbxassetid://5108535320",
                    ImageColor3 = Color3.fromRGB(255, 0, 0),
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(2, 2, 298, 298)
                }, {
                    utility:Create("ImageLabel", {
                        Name = "White_Overlay",
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 60),
                        Image = "rbxassetid://5107152351",
                        SliceCenter = Rect.new(2, 2, 298, 298)
                    }),
                    utility:Create("ImageLabel", {
                        Name = "Black_Overlay",
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 60),
                        Image = "rbxassetid://5107152095",
                        SliceCenter = Rect.new(2, 2, 298, 298)
                    }),
                    utility:Create("ImageLabel", {
                        Name = "Cursor",
                        BackgroundColor3 = themes.TextColor,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0, 10, 0, 10),
                        Position = UDim2.new(0, 0, 0, 0),
                        Image = "rbxassetid://5100115962",
                        SliceCenter = Rect.new(2, 2, 298, 298)
                    })
                }),
                utility:Create("ImageButton", {
                    Name = "Color",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Position = UDim2.new(0, 0, 0, 4),
                    Selectable = false,
                    Size = UDim2.new(1, 0, 0, 16),
                    ZIndex = 2,
                    AutoButtonColor = false,
                    Image = "rbxassetid://5028857472",
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(2, 2, 298, 298)
                }, {
                    utility:Create("Frame", {
                        Name = "Select",
                        BackgroundColor3 = themes.TextColor,
                        BorderSizePixel = 1,
                        Position = UDim2.new(1, 0, 0, 0),
                        Size = UDim2.new(0, 2, 1, 0),
                        ZIndex = 2
                    }),
                    utility:Create("UIGradient", {
                        Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
                            ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
                            ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
                            ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
                            ColorSequenceKeypoint.new(0.66, Color3.fromRGB(0, 0, 255)),
                            ColorSequenceKeypoint.new(0.82, Color3.fromRGB(255, 0, 255)),
                            ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0))
                        })
                    })
                }),
                utility:Create("Frame", {
                    Name = "Inputs",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 10, 0, 158),
                    Size = UDim2.new(1, 0, 0, 16)
                }, {
                    utility:Create("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 6)
                    }),
                    utility:Create("ImageLabel", {
                        Name = "R",
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(0.305, 0, 1, 0),
                        ZIndex = 2,
                        Image = "rbxassetid://5028857472",
                        ImageColor3 = themes.DarkContrast,
                        ScaleType = Enum.ScaleType.Slice,
                        SliceCenter = Rect.new(2, 2, 298, 298)
                    }, {
                        utility:Create("TextLabel", {
                            Name = "Text",
                            BackgroundTransparency = 1,
                            Size = UDim2.new(0.4, 0, 1, 0),
                            ZIndex = 2,
                            Font = Enum.Font.Gotham,
                            Text = "R:",
                            TextColor3 = themes.TextColor,
                            TextSize = 10
                        }),
                        utility:Create("TextBox", {
                            Name = "Textbox",
                            BackgroundTransparency = 1,
                            Position = UDim2.new(0.3, 0, 0, 0),
                            Size = UDim2.new(0.6, 0, 1, 0),
                            ZIndex = 2,
                            Font = Enum.Font.Gotham,
                            Text = "255",
                            TextColor3 = themes.TextColor,
                            TextSize = 10
                        })
                    }),
                    utility:Create("ImageLabel", {
                        Name = "G",
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(0.305, 0, 1, 0),
                        ZIndex = 2,
                        Image = "rbxassetid://5028857472",
                        ImageColor3 = themes.DarkContrast,
                        ScaleType = Enum.ScaleType.Slice,
                        SliceCenter = Rect.new(2, 2, 298, 298)
                    }, {
                        utility:Create("TextLabel", {
                            Name = "Text",
                            BackgroundTransparency = 1,
                            ZIndex = 2,
                            Size = UDim2.new(0.4, 0, 1, 0),
                            Font = Enum.Font.Gotham,
                            Text = "G:",
                            TextColor3 = themes.TextColor,
                            TextSize = 10
                        }),
                        utility:Create("TextBox", {
                            Name = "Textbox",
                            BackgroundTransparency = 1,
                            Position = UDim2.new(0.3, 0, 0, 0),
                            Size = UDim2.new(0.6, 0, 1, 0),
                            ZIndex = 2,
                            Font = Enum.Font.Gotham,
                            Text = "255",
                            TextColor3 = themes.TextColor,
                            TextSize = 10
                        })
                    }),
                    utility:Create("ImageLabel", {
                        Name = "B",
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(0.305, 0, 1, 0),
                        ZIndex = 2,
                        Image = "rbxassetid://5028857472",
                        ImageColor3 = themes.DarkContrast,
                        ScaleType = Enum.ScaleType.Slice,
                        SliceCenter = Rect.new(2, 2, 298, 298)
                    }, {
                        utility:Create("TextLabel", {
                            Name = "Text",
                            BackgroundTransparency = 1,
                            Size = UDim2.new(0.4, 0, 1, 0),
                            ZIndex = 2,
                            Font = Enum.Font.Gotham,
                            Text = "B:",
                            TextColor3 = themes.TextColor,
                            TextSize = 10
                        }),
                        utility:Create("TextBox", {
                            Name = "Textbox",
                            BackgroundTransparency = 1,
                            Position = UDim2.new(0.3, 0, 0, 0),
                            Size = UDim2.new(0.6, 0, 1, 0),
                            ZIndex = 2,
                            Font = Enum.Font.Gotham,
                            Text = "255",
                            TextColor3 = themes.TextColor,
                            TextSize = 10
                        })
                    }),
                }),
                utility:Create("ImageButton", {
                    Name = "Button",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, 20),
                    ZIndex = 2,
                    Image = "rbxassetid://5028857472",
                    ImageColor3 = themes.DarkContrast,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(2, 2, 298, 298)
                }, {
                    utility:Create("TextLabel", {
                        Name = "Text",
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 1, 0),
                        ZIndex = 3,
                        Font = Enum.Font.Gotham,
                        Text = "Submit",
                        TextColor3 = themes.TextColor,
                        TextSize = 11
                    })
                })
            })
        })
        utility:DraggingEnabled(tab)
        table.insert(self.modules, colorpicker)
        RegisterLocal(colorpicker.Title, titleKey)
        RegisterLocal(tab.Title, titleKey)
        local allowed = {[""] = true}
        local canvas = tab.Container.Canvas
        local color = tab.Container.Color
        local canvasSize, canvasPosition = canvas.AbsoluteSize, canvas.AbsolutePosition
        local colorSize, colorPosition = color.AbsoluteSize, color.AbsolutePosition
        local draggingColor, draggingCanvas
        local color3 = default or Color3.fromRGB(255, 255, 255)
        local hue, sat, brightness = 0, 0, 1
        local rgb = {r = 255, g = 255, b = 255}
        self.colorpickers[colorpicker] = {
            tab = tab,
            callback = function(prop, value)
                rgb[prop] = value
                hue, sat, brightness = Color3.toHSV(Color3.fromRGB(rgb.r, rgb.g, rgb.b))
            end
        }
        local cb = function(value)
            if callback then
                callback(value, function(...) self:updateColorPicker(colorpicker, ...) end)
            end
        end
        utility:DraggingEnded(function() draggingColor, draggingCanvas = false, false end)
        if default then
            self:updateColorPicker(colorpicker, nil, default)
            hue, sat, brightness = Color3.toHSV(default)
            default = Color3.fromHSV(hue, sat, brightness)
            for i, prop in pairs({"r", "g", "b"}) do
                rgb[prop] = default[prop:upper()] * 255
            end
        end
        for i, container in pairs(tab.Container.Inputs:GetChildren()) do
            if container:IsA("ImageLabel") then
                local textbox = container.Textbox
                local focused
                textbox.Focused:Connect(function() focused = true end)
                textbox.FocusLost:Connect(function()
                    focused = false
                    if not tonumber(textbox.Text) then
                        textbox.Text = math.floor(rgb[container.Name:lower()])
                    end
                end)
                textbox:GetPropertyChangedSignal("Text"):Connect(function()
                    local text = textbox.Text
                    if not allowed[text] and not tonumber(text) then
                        textbox.Text = text:sub(1, #text - 1)
                    elseif focused and not allowed[text] then
                        rgb[container.Name:lower()] = math.clamp(tonumber(textbox.Text), 0, 255)
                        local c3 = Color3.fromRGB(rgb.r, rgb.g, rgb.b)
                        hue, sat, brightness = Color3.toHSV(c3)
                        self:updateColorPicker(colorpicker, nil, c3)
                        cb(c3)
                    end
                end)
            end
        end
        canvas.MouseButton1Down:Connect(function()
            draggingCanvas = true
            while draggingCanvas do
                local x, y = mouse.X, mouse.Y
                sat = math.clamp((x - canvasPosition.X) / canvasSize.X, 0, 1)
                brightness = 1 - math.clamp((y - canvasPosition.Y) / canvasSize.Y, 0, 1)
                color3 = Color3.fromHSV(hue, sat, brightness)
                for i, prop in pairs({"r", "g", "b"}) do
                    rgb[prop] = color3[prop:upper()] * 255
                end
                self:updateColorPicker(colorpicker, nil, {hue, sat, brightness})
                utility:Tween(canvas.Cursor, {Position = UDim2.new(sat, 0, 1 - brightness, 0)}, 0.1)
                cb(color3)
                utility:Wait()
            end
        end)
        color.MouseButton1Down:Connect(function()
            draggingColor = true
            while draggingColor do
                hue = 1 - math.clamp(1 - ((mouse.X - colorPosition.X) / colorSize.X), 0, 1)
                color3 = Color3.fromHSV(hue, sat, brightness)
                for i, prop in pairs({"r", "g", "b"}) do
                    rgb[prop] = color3[prop:upper()] * 255
                end
                local x = hue
                self:updateColorPicker(colorpicker, nil, {hue, sat, brightness})
                utility:Tween(tab.Container.Color.Select, {Position = UDim2.new(x, 0, 0, 0)}, 0.1)
                cb(color3)
                utility:Wait()
            end
        end)
        local button = colorpicker.Button
        local toggle, debounce, animate
        local lastColor = Color3.fromHSV(hue, sat, brightness)
        animate = function(visible, overwrite)
            if overwrite then
                if not toggle then return end
                if debounce then while debounce do utility:Wait() end end
            elseif not overwrite then
                if debounce then return end
                if button.ImageTransparency == 0 then utility:Pop(button, 10) end
            end
            toggle = visible
            debounce = true
            if visible then
                if self.page.library.activePicker and self.page.library.activePicker ~= animate then
                    self.page.library.activePicker(nil, true)
                end
                self.page.library.activePicker = animate
                lastColor = Color3.fromHSV(hue, sat, brightness)
                local x1, x2 = button.AbsoluteSize.X / 2, 162
                local px, py = button.AbsolutePosition.X, button.AbsolutePosition.Y
                tab.ClipsDescendants = true
                tab.Visible = true
                tab.Size = UDim2.new(0, 0, 0, 0)
                tab.Position = UDim2.new(0, x1 + x2 + px, 0, py)
                utility:Tween(tab, {Size = UDim2.new(0, 162, 0, 169)}, 0.2)
                wait(0.2)
                tab.ClipsDescendants = false
                canvasSize, canvasPosition = canvas.AbsoluteSize, canvas.AbsolutePosition
                colorSize, colorPosition = color.AbsoluteSize, color.AbsolutePosition
            else
                utility:Tween(tab, {Size = UDim2.new(0, 0, 0, 0)}, 0.2)
                tab.ClipsDescendants = true
                wait(0.2)
                tab.Visible = false
            end
            debounce = false
        end
        local toggleTab = function() animate(not toggle) end
        button.MouseButton1Click:Connect(toggleTab)
        colorpicker.MouseButton1Click:Connect(toggleTab)
        tab.Container.Button.MouseButton1Click:Connect(function() animate() end)
        tab.Close.MouseButton1Click:Connect(function()
            self:updateColorPicker(colorpicker, nil, lastColor)
            animate()
        end)
        local cpfunc = {}
        cpfunc.Value = lastColor
        return cpfunc, colorpicker
    end
    function library:SelectPage(page, toggle)
        if toggle and self.focusedPage == page then return end
        local button = page.button
        if toggle then
            button.Title.TextTransparency = 0
            button.Title.Font = Enum.Font.GothamSemibold
            if button:FindFirstChild("Icon") then button.Icon.ImageTransparency = 0 end
            local focusedPage = self.focusedPage
            self.focusedPage = page
            if focusedPage then self:SelectPage(focusedPage) end
            local existingSections = focusedPage and #focusedPage.sections or 0
            local sectionsRequired = #page.sections - existingSections
            page:Resize()
            for i, section in pairs(page.sections) do
                section.container.Parent.ImageTransparency = 0
            end
            if sectionsRequired < 0 then
                for i = existingSections, #page.sections + 1, -1 do
                    local section = focusedPage.sections[i].container.Parent
                    utility:Tween(section, {ImageTransparency = 1}, 0.1)
                end
            end
            wait(0.1)
            page.container.Visible = true
            if focusedPage then focusedPage.container.Visible = false end
            if sectionsRequired > 0 then
                for i = existingSections + 1, #page.sections do
                    local section = page.sections[i].container.Parent
                    section.ImageTransparency = 1
                    utility:Tween(section, {ImageTransparency = 0}, 0.05)
                end
            end
            wait(0.05)
            for i, section in pairs(page.sections) do
                utility:Tween(section.container.Title, {TextTransparency = 0}, 0.1)
                section:Resize(true)
                wait(0.05)
            end
            wait(0.05)
            page:Resize(true)
        else
            button.Title.Font = Enum.Font.Gotham
            button.Title.TextTransparency = 0
            if button:FindFirstChild("Icon") then button.Icon.ImageTransparency = 0 end
            for i, section in pairs(page.sections) do
                utility:Tween(section.container.Parent, {Size = UDim2.new(1, -10, 0, 28)}, 0.1)
                utility:Tween(section.container.Title, {TextTransparency = 1}, 0.1)
            end
            wait(0.1)
            page.lastPosition = page.container.CanvasPosition.Y
            page:Resize()
        end
    end
    function page:Resize(scroll)
        local padding = 10
        local size = 0
        for i, section in pairs(self.sections) do
            size = size + section.container.Parent.AbsoluteSize.Y + padding
        end
        self.container.CanvasSize = UDim2.new(0, 0, 0, size)
        self.container.ScrollBarImageTransparency = size > self.container.AbsoluteSize.Y
        if scroll then
            utility:Tween(self.container, {CanvasPosition = Vector2.new(0, self.lastPosition or 0)}, 0.2)
        end
    end
    function section:Resize(smooth)
        if self.page.library.focusedPage ~= self.page then return end
        local padding = 4
        local size = (4 * padding) + self.container.Title.AbsoluteSize.Y
        for i, module in pairs(self.modules) do
            size = size + module.AbsoluteSize.Y + padding
        end
        if smooth then
            utility:Tween(self.container.Parent, {Size = UDim2.new(1, -10, 0, size)}, 0.05)
        else
            self.container.Parent.Size = UDim2.new(1, -10, 0, size)
            self.page:Resize()
        end
    end
    function section:getModule(info)
        if table.find(self.modules, info) then return info end
        for i, module in pairs(self.modules) do
            if (module:FindFirstChild("Title") or module:FindFirstChild("TextBox", true)).Text == info then
                return module
            end
        end
        error("No module found under "..tostring(info))
    end
    function section:updateButton(button, title)
        button = self:getModule(button)
        button.Title.Text = title
    end
    function section:updateToggle(toggle, title, value)
        spawn(function()
            toggle = self:getModule(toggle)
            local position = {In = UDim2.new(0, 2, 0.5, -6), Out = UDim2.new(0, 20, 0.5, -6)}
            local color = {In = themes.NotToggledColor, Out = themes.ToggledColor}
            local frame = toggle.Button.Frame
            local btn = toggle.Button
            value = value and "Out" or "In"
            if title then toggle.Title.Text = title end
            utility:Tween(frame, {Size = UDim2.new(1, -22, 1, -9), Position = position[value] + UDim2.new(0, 0, 0, 2.5)}, 0.2)
            utility:Tween(btn, {ImageColor3 = color[value]}, 0.2)
            wait(0.1)
            utility:Tween(frame, {Size = UDim2.new(1, -22, 1, -4), Position = position[value]}, 0.1)
        end)
    end
    function section:updateTextbox(textbox, title, value)
        textbox = self:getModule(textbox)
        if title then textbox.Title.Text = title end
        if value then textbox.Button.Textbox.Text = value end
    end
    function section:updateKeybind(keybind, title, key)
        keybind = self:getModule(keybind)
        local text = keybind.Button.Text
        local bind = self.binds[keybind]
        if title then keybind.Title.Text = title end
        if bind.connection then bind.connection = bind.connection:UnBind() end
        bind.key = key
        if key then
            self.binds[keybind].connection = utility:BindToKey(key, bind.callback)
            text.Text = key.Name
        else
            text.Text = "None"
        end
    end
    function section:updateColorPicker(colorpicker, title, color)
        colorpicker = self:getModule(colorpicker)
        local picker = self.colorpickers[colorpicker]
        local tab = picker.tab
        if title then
            colorpicker.Title.Text = title
            tab.Title.Text = title
        end
        local color3
        local hue, sat, brightness
        if type(color) == "table" then
            hue, sat, brightness = unpack(color)
            color3 = Color3.fromHSV(hue, sat, brightness)
        else
            color3 = color
            hue, sat, brightness = Color3.toHSV(color3)
        end
        utility:Tween(colorpicker.Button, {ImageColor3 = color3}, 0.5)
        utility:Tween(tab.Container.Color.Select, {Position = UDim2.new(hue, 0, 0, 0)}, 0.1)
        utility:Tween(tab.Container.Canvas, {ImageColor3 = Color3.fromHSV(hue, 1, 1)}, 0.5)
        utility:Tween(tab.Container.Canvas.Cursor, {Position = UDim2.new(sat, 0, 1 - brightness)}, 0.5)
        for i, container in pairs(tab.Container.Inputs:GetChildren()) do
            if container:IsA("ImageLabel") then
                local value = math.clamp(color3[container.Name], 0, 1) * 255
                container.Textbox.Text = math.floor(value)
            end
        end
    end
    function section:updateSlider(slider, title, value, min, max, lvalue)
        slider = self:getModule(slider)
        if title then slider.Title.Text = title end
        local bar = slider.Slider.Bar
        local percent = (mouse.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X
        if value then
            percent = (value - min) / (max - min)
        end
        percent = math.clamp(percent, 0, 1)
        value = value or math.floor(min + (max - min) * percent)
        slider.TextBox.Text = value
        utility:Tween(bar.Fill, {Size = UDim2.new(percent, 0, 1, 0), ImageColor3 = themes.SliderColor}, 0.1)
        if value ~= lvalue and slider.ImageTransparency == 0 then
            utility:Pop(slider, 10)
        end
        return value
    end
    local FlagLangs = {English = true, Russian = true, Ukrainian = true}
    local LangIcons = {
        English = 13726910007,
        Russian = 6035709786,
        Ukrainian = 11959447257,
    }
    local drawFlag
    local function makeFlag(parent, lang)
        local iconId = LangIcons[lang]
        if iconId then
            local img = Instance.new("ImageLabel")
            img.Name = "Flag"
            img.BackgroundTransparency = 1
            img.AnchorPoint = Vector2.new(0, 0.5)
            img.Position = UDim2.new(0, 10, 0.5, 0)
            img.Size = UDim2.new(0, 20, 0, 20)
            img.ZIndex = 3
            img.Image = "rbxassetid://" .. tostring(iconId)
            img.ScaleType = Enum.ScaleType.Fit
            img.Parent = parent
            task.spawn(function()
                pcall(function()
                    game:GetService("ContentProvider"):PreloadAsync({img})
                end)
                task.wait(0.3)
                if img.Parent and not img.IsLoaded then
                    img:Destroy()
                    drawFlag(parent, lang)
                end
            end)
            return
        end
        drawFlag(parent, lang)
    end
    drawFlag = function(parent, lang)
        local flag = Instance.new("Frame")
        flag.Name = "Flag"
        flag.AnchorPoint = Vector2.new(0, 0.5)
        flag.Position = UDim2.new(0, 10, 0.5, 0)
        flag.Size = UDim2.new(0, 22, 0, 14)
        flag.BorderSizePixel = 0
        flag.ClipsDescendants = true
        flag.ZIndex = 3
        Instance.new("UICorner", flag).CornerRadius = UDim.new(0, 2)
        local function rect(cx, cy, w, h, color, rot)
            local f = Instance.new("Frame")
            f.BorderSizePixel = 0
            f.AnchorPoint = Vector2.new(0.5, 0.5)
            f.Position = UDim2.new(0, cx, 0, cy)
            f.Size = UDim2.new(0, w, 0, h)
            f.BackgroundColor3 = color
            f.Rotation = rot or 0
            f.ZIndex = 4
            f.Parent = flag
        end
        if lang == "Ukrainian" then
            flag.BackgroundColor3 = Color3.fromRGB(0, 87, 183)
            rect(11, 10.5, 22, 7, Color3.fromRGB(255, 215, 0))
        elseif lang == "Russian" then
            flag.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            rect(11, 7, 22, 4.67, Color3.fromRGB(0, 57, 166))
            rect(11, 11.67, 22, 4.67, Color3.fromRGB(213, 43, 30))
        else
            flag.BackgroundColor3 = Color3.fromRGB(1, 33, 105)
            local white, red = Color3.new(1, 1, 1), Color3.fromRGB(200, 16, 46)
            rect(11, 7, 30, 3, white, 32.5)
            rect(11, 7, 30, 3, white, -32.5)
            rect(11, 7, 30, 1.2, red, 32.5)
            rect(11, 7, 30, 1.2, red, -32.5)
            rect(11, 7, 22, 5, white)
            rect(11, 7, 5, 14, white)
            rect(11, 7, 22, 3, red)
            rect(11, 7, 3, 14, red)
        end
        flag.Parent = parent
    end
    function section:updateDropdown(dropdown, title, list, callback)
        spawn(function()
            dropdown = self:getModule(dropdown)
            if title then dropdown.Search.TextBox.Text = title end
            for _, child in ipairs(dropdown.List.Frame:GetChildren()) do
                if child:IsA("ImageButton") then child:Destroy() end
            end
            local entries = 0
            utility:Pop(dropdown.Search, 10)
            for i, value in pairs(list or {}) do
                local hasFlag = FlagLangs[value]
                local button = utility:Create("ImageButton", {
                    Parent = dropdown.List.Frame,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, 30),
                    ZIndex = 2,
                    Image = "rbxassetid://5028857472",
                    ImageColor3 = themes.DarkContrast,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(2, 2, 298, 298)
                }, {
                    utility:Create("TextLabel", {
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, hasFlag and 40 or 10, 0, 0),
                        Size = UDim2.new(1, hasFlag and -40 or -10, 1, 0),
                        ZIndex = 3,
                        Font = Enum.Font.Gotham,
                        Text = value,
                        TextColor3 = themes.TextColor,
                        TextSize = 12,
                        TextXAlignment = "Left",
                        TextTransparency = 0.1
                    })
                })
                if hasFlag then makeFlag(button, value) end
                button.MouseButton1Click:Connect(function()
                    if callback then
                        callback(value, function(...) self:updateDropdown(dropdown, ...) end)
                    end
                    self:updateDropdown(dropdown, value, nil, callback)
                end)
                entries = entries + 1
            end
            local frame = dropdown.List.Frame
            local targetH = (entries == 0 and 30) or math.clamp(entries, 0, 3) * 34 + 38
            utility:Tween(dropdown, {Size = UDim2.new(1, 0, 0, targetH)}, 0.3)
            utility:Tween(dropdown.Search.Button, {Rotation = list and 180 or 0}, 0.3)
            if entries > 3 then
                for i, button in pairs(frame:GetChildren()) do
                    if button:IsA("ImageButton") then
                        button.Size = UDim2.new(1, -6, 0, 30)
                    end
                end
                frame.CanvasSize = UDim2.new(0, 0, 0, (entries * 34) - 4)
                frame.ScrollBarImageTransparency = 0
            else
                frame.CanvasSize = UDim2.new(0, 0, 0, 0)
                frame.ScrollBarImageTransparency = 1
            end
            wait(0.3)
            self:Resize(true)
            wait(0.06)
            self.page:Resize()
        end)
    end
end
local win = library.new("Terminator1 Hub")
local Options = {}
local Toggles = {}
local function makeToggle(name, value)
    local t = {Value = value}
    Toggles[name] = t
    return t
end
local PlayerService = game:GetService("Players")
local LocalP = PlayerService.LocalPlayer
local IconMain = 125195291894055
local IconESP = 120129574453255
local IconCombat = 95264995174476
local IconSettings = 7059346373
local TabMain = win:NewPage("Main", IconMain)
local GroupMain = TabMain:NewSecction("Main")
makeToggle("AntiAFK", false)
GroupMain:Toggle("AntiAFK", false, function(state)
    Toggles.AntiAFK.Value = state
    if state then
        LocalP.Idled:Connect(function()
            if Toggles.AntiAFK.Value then
                local vu = game:GetService("VirtualUser")
                vu:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
                task.wait(1)
                vu:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
            end
        end)
    end
end)
local originalFogStart = LightingService.FogStart
local originalFogEnd = LightingService.FogEnd
local originalAtmosphereDensities = {}
local fogConnections = {}
local function applyNoFog()
    LightingService.FogStart = 0
    LightingService.FogEnd = 999999999
    originalAtmosphereDensities = {}
    for _, child in ipairs(LightingService:GetChildren()) do
        if child:IsA("Atmosphere") then
            originalAtmosphereDensities[child] = child.Density
            child.Density = 0
        end
    end
end
makeToggle("NoFog", false)
GroupMain:Toggle("NoFog", false, function(state)
    Toggles.NoFog.Value = state
    if state then
        originalFogStart = LightingService.FogStart
        originalFogEnd = LightingService.FogEnd
        applyNoFog()
        fogConnections.FogEnd = LightingService:GetPropertyChangedSignal("FogEnd"):Connect(function()
            if Toggles.NoFog.Value then LightingService.FogEnd = 999999999 end
        end)
        fogConnections.FogStart = LightingService:GetPropertyChangedSignal("FogStart"):Connect(function()
            if Toggles.NoFog.Value then LightingService.FogStart = 0 end
        end)
    else
        for _, conn in pairs(fogConnections) do conn:Disconnect() end
        fogConnections = {}
        LightingService.FogStart = originalFogStart
        LightingService.FogEnd = originalFogEnd
        for atmosphere, density in pairs(originalAtmosphereDensities) do
            if atmosphere and atmosphere.Parent then atmosphere.Density = density end
        end
        originalAtmosphereDensities = {}
    end
end)
local VirtualInputManager = game:GetService("VirtualInputManager")
local PICKUP_NAMES = {"ak-12", "ak-74m", "aks-74u", "ak-74u", "svd", "rpg", "m16", "ammo"}
local PICKUP_RADIUS = 14
makeToggle("AutoPickup", false)
GroupMain:Toggle("AutoPickup", false, function(state)
    Toggles.AutoPickup.Value = state
end)
local function normalizeName(s)
    return (string.lower(tostring(s or "")):gsub("[^%w]", ""))
end
local PICKUP_KEYS = {}
for _, n in ipairs(PICKUP_NAMES) do PICKUP_KEYS[#PICKUP_KEYS + 1] = normalizeName(n) end
local function matchesPickup(name)
    local n = normalizeName(name)
    if n == "" then return false end
    for _, k in ipairs(PICKUP_KEYS) do
        if n:find(k, 1, true) then return true end
    end
    return false
end
local function getObjectPart(obj)
    if obj:IsA("BasePart") then return obj end
    if obj:IsA("Model") then return obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true) end
    return obj:FindFirstChildWhichIsA("BasePart", true)
end
local pickupCandidates = {}
local function considerPickup(inst)
    if inst:IsA("Model") or inst:IsA("Tool") or inst:IsA("BasePart") then
        if matchesPickup(inst.Name) then pickupCandidates[inst] = true end
    end
end
pcall(function()
    WorkspaceService.DescendantAdded:Connect(function(inst)
        pcall(considerPickup, inst)
    end)
end)
task.spawn(function()
    local n = 0
    for _, inst in ipairs(WorkspaceService:GetDescendants()) do
        pcall(considerPickup, inst)
        n = n + 1
        if n % 500 == 0 then task.wait() end
    end
end)
local function isWorldItem(inst)
    local cam = WorkspaceService.CurrentCamera
    if cam and inst:IsDescendantOf(cam) then return false end
    local myChar = LocalP.Character
    if myChar and inst:IsDescendantOf(myChar) then return false end
    if inst:IsA("Model") and inst:FindFirstChildOfClass("Humanoid") then return false end
    local m = inst:FindFirstAncestorOfClass("Model")
    while m do
        if m:FindFirstChildOfClass("Humanoid") then return false end
        m = m:FindFirstAncestorOfClass("Model")
    end
    return true
end
local function getCollectRemote()
    local rs = game:GetService("ReplicatedStorage")
    local network = rs:FindFirstChild("network")
    local pickupFolder = network and network:FindFirstChild("pickup")
    return pickupFolder and pickupFolder:FindFirstChild("collect")
end
local lastTry = {}
task.spawn(function()
    while true do
        task.wait(0.1)
        pcall(function()
            if not Toggles.AutoPickup.Value then return end
            local char = LocalP.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if not root then return end
            local remote = getCollectRemote()
            if not remote then return end
            local now = tick()
            for inst in pairs(pickupCandidates) do
                if not inst.Parent or not inst:IsDescendantOf(WorkspaceService) then
                    pickupCandidates[inst] = nil
                    lastTry[inst] = nil
                elseif not pickupCandidates[inst.Parent]
                    and (not lastTry[inst] or now - lastTry[inst] > 0.5)
                    and isWorldItem(inst) then
                    local part = getObjectPart(inst)
                    if part and (part.Position - root.Position).Magnitude <= PICKUP_RADIUS then
                        lastTry[inst] = now
                        remote:FireServer(inst)
                    end
                end
            end
        end)
    end
end)
makeToggle("CustomFOV", false)
local CustomFOVSlider
CustomFOVSlider = GroupMain:Slider("CustomFOV", 70, 70, 120, function(value)
    Options.CustomFOV = {Value = value}
end)
local TabESP = win:NewPage("ESP", IconESP)
local GroupESP = TabESP:NewSecction("Roles")
makeToggle("VisualActive", false)
GroupESP:Toggle("Enable", false, function(s) Toggles.VisualActive.Value = s end)
makeToggle("VisualTeamCheck", false)
GroupESP:Toggle("TeamCheck", false, function(s) Toggles.VisualTeamCheck.Value = s end)
makeToggle("ToggleBox", false)
GroupESP:Toggle("Box", false, function(s) Toggles.ToggleBox.Value = s end)
makeToggle("ToggleGlow", false)
GroupESP:Toggle("Glow", false, function(s) Toggles.ToggleGlow.Value = s end)
local glowTransparency = {Value = 50}
GroupESP:Slider("GlowTransp", 0, 50, 100, function(v)
    glowTransparency.Value = v
end)
makeToggle("ToggleSkeleton", false)
GroupESP:Toggle("Skeleton", false, function(s) Toggles.ToggleSkeleton.Value = s end)
local SkeletonColor = {Value = Color3.fromRGB(255, 255, 255)}
GroupESP:ColorPicker("SkeletonColor", Color3.fromRGB(255, 255, 255), function(c)
    SkeletonColor.Value = c
end)
makeToggle("ToggleTracers", false)
GroupESP:Toggle("Tracers", false, function(s) Toggles.ToggleTracers.Value = s end)
local TracerColor = {Value = Color3.fromRGB(255, 255, 255)}
GroupESP:ColorPicker("TracerColor", Color3.fromRGB(255, 255, 255), function(c)
    TracerColor.Value = c
end)
local TracerOrigin = {Value = "Bottom"}
GroupESP:Dropdown("TracerOrigin", {"Bottom", "Center", "Top"}, function(v)
    TracerOrigin.Value = v
end)
makeToggle("ToggleName", false)
GroupESP:Toggle("Nickname", false, function(s) Toggles.ToggleName.Value = s end)
makeToggle("ToggleDistance", false)
GroupESP:Toggle("Distance", false, function(s) Toggles.ToggleDistance.Value = s end)
makeToggle("ToggleHealth", false)
GroupESP:Toggle("Health", false, function(s) Toggles.ToggleHealth.Value = s end)
local HealthStyle = {Value = "Bar"}
GroupESP:Dropdown("Style", {"Text", "Bar"}, function(v)
    HealthStyle.Value = v
end)
local ESPFont = {Value = "Fantasy"}
GroupESP:Dropdown("FontStyle", {"Code", "RobotoMono", "SourceSans", "Gotham", "Arcade", "Ubuntu", "Fantasy"}, function(v)
    ESPFont.Value = v
end)
local MaxDistance = {Value = 3000}
GroupESP:Slider("MaxDistance", 100, 3000, 5000, function(v)
    MaxDistance.Value = v
end)
local GroupDrones = TabESP:NewSecction("FPVDrone")
makeToggle("ToggleDrones", false)
GroupDrones:Toggle("Enable", false, function(s) Toggles.ToggleDrones.Value = s end)
makeToggle("DroneBox", false)
GroupDrones:Toggle("Box", false, function(s) Toggles.DroneBox.Value = s end)
makeToggle("DroneTeamCheck", false)
GroupDrones:Toggle("TeamCheck", false, function(s) Toggles.DroneTeamCheck.Value = s end)
makeToggle("DroneDistance", false)
GroupDrones:Toggle("Distance", false, function(s) Toggles.DroneDistance.Value = s end)
local ForceScan = function() end
local GroupRole = TabESP:NewSecction("Role")
local MySide = {Value = "Auto"}
GroupRole:Dropdown("MySide", {"Auto", "Defenders", "Attackers"}, function(v)
    MySide.Value = v
    ForceScan()
end)
makeToggle("FlipColors", false)
GroupRole:Toggle("Flip", false, function(s)
    Toggles.FlipColors.Value = s
    ForceScan()
end)
local TabCombat = win:NewPage("Combat", IconCombat)
local GroupAim = TabCombat:NewSecction("Aimbot")
makeToggle("AimEnabled", false)
local AimToggleObj = GroupAim:Toggle("Enable", false, function(s) Toggles.AimEnabled.Value = s end)
local AimKeyCode = {Value = Enum.KeyCode.E}
GroupAim:Keybind("AimKey", Enum.KeyCode.E, function() end, function(key)
    if key then AimKeyCode.Value = key.KeyCode end
end)
local AimMode = {Value = "Hold"}
GroupAim:Dropdown("AimMode", {"Hold", "Toggle", "Always"}, function(v) AimMode.Value = v end)
local AimFOV = {Value = 150}
GroupAim:Slider("FOV", 30, 150, 500, function(v) AimFOV.Value = v end)
local AimSmooth = {Value = 2}
GroupAim:Slider("Smoothness", 1, 2, 50, function(v) AimSmooth.Value = v end)
makeToggle("AimShowFOV", false)
GroupAim:Toggle("FOV", false, function(s) Toggles.AimShowFOV.Value = s end)
local AimFOVColor = {Value = Color3.fromRGB(255, 255, 255)}
GroupAim:ColorPicker("AimFOVColor", Color3.fromRGB(255, 255, 255), function(c) AimFOVColor.Value = c end)
local GroupAimTarget = TabCombat:NewSecction("Bone")
local AimBone = {Value = "Head"}
GroupAimTarget:Dropdown("Target", {"Head", "Torso", "HumanoidRootPart"}, function(v) AimBone.Value = v end)
makeToggle("AimTeamCheck", false)
GroupAimTarget:Toggle("TeamCheck", false, function(s) Toggles.AimTeamCheck.Value = s end)
makeToggle("AimWallCheck", false)
GroupAimTarget:Toggle("WallCheck", false, function(s) Toggles.AimWallCheck.Value = s end)
local AimMaxDistance = {Value = 3000}
GroupAimTarget:Slider("MaxDistance", 100, 3000, 5000, function(v) AimMaxDistance.Value = v end)
local GroupSilent = TabCombat:NewSecction("Silent")
makeToggle("SilentEnabled", false)
GroupSilent:Toggle("Enable", false, function(s) Toggles.SilentEnabled.Value = s end)
makeToggle("SilentTeamCheck", false)
GroupSilent:Toggle("TeamCheck", false, function(s) Toggles.SilentTeamCheck.Value = s end)
makeToggle("SilentShowFOV", false)
GroupSilent:Toggle("FOV", false, function(s) Toggles.SilentShowFOV.Value = s end)
local SilentFOV = {Value = 300}
GroupSilent:Slider("FOV", 30, 300, 800, function(v) SilentFOV.Value = v end)
local SilentFOVColor = {Value = Color3.fromRGB(255, 255, 255)}
GroupSilent:ColorPicker("AimFOVColor", Color3.fromRGB(255, 255, 255), function(c) SilentFOVColor.Value = c end)
local SilentMaxDistance = {Value = 5000}
GroupSilent:Slider("MaxDistance", 100, 5000, 10000, function(v) SilentMaxDistance.Value = v end)
local SilentWarning = utility:Create("ImageLabel", {
    Name = "SilentWarning",
    Parent = GroupSilent.container,
    BackgroundTransparency = 1,
    Size = UDim2.new(1, 0, 0, 34),
    ZIndex = 2,
    Image = "rbxassetid://5028857472",
    ImageColor3 = Color3.fromRGB(60, 20, 20),
    ScaleType = Enum.ScaleType.Slice,
    SliceCenter = Rect.new(2, 2, 298, 298)
}, {
    utility:Create("ImageLabel", {
        Name = "Icon",
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 8, 0.5, 0),
        Size = UDim2.new(0, 20, 0, 20),
        ZIndex = 3,
        Image = "rbxassetid://80780628588275",
        ScaleType = Enum.ScaleType.Fit
    }),
    utility:Create("TextLabel", {
        Name = "Text",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 34, 0, 0),
        Size = UDim2.new(1, -42, 1, 0),
        ZIndex = 3,
        Font = Enum.Font.GothamBold,
        Text = "Risk Ban! - NOT recommended!",
        TextColor3 = Color3.fromRGB(255, 80, 80),
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left
    })
})
table.insert(GroupSilent.modules, SilentWarning)
local SettingsTab = win:NewPage("Settings", IconSettings)
local GroupMenu = SettingsTab:NewSecction("Menu")
local GroupProfile = SettingsTab:NewSecction("Profile:")
local ProfileShow = {Avatar = true, Name = true, UserName = false, UserId = false, FPS = true}
local function layoutProfile()
    local pages = win.container.Main.Pages
    local order = {
        {"FpsLabel",   14, ProfileShow.FPS},
        {"IdLabel",    12, ProfileShow.UserId},
        {"UserLabel",  12, ProfileShow.UserName},
        {"PlayerName", 14, ProfileShow.Name},
        {"HubLogo",    70, ProfileShow.Avatar},
    }
    local offset = 4
    for _, item in ipairs(order) do
        local obj = pages:FindFirstChild(item[1])
        if obj then
            obj.Visible = item[3]
            if item[3] then
                obj.Position = UDim2.new(0.5, 0, 1, -offset)
                offset = offset + item[2] + 3
            end
        end
    end
end
GroupProfile:Toggle("ShowAvatar", true, function(s) ProfileShow.Avatar = s; layoutProfile() end)
GroupProfile:Toggle("ShowName", true, function(s) ProfileShow.Name = s; layoutProfile() end)
GroupProfile:Toggle("ShowUsername", false, function(s) ProfileShow.UserName = s; layoutProfile() end)
GroupProfile:Toggle("ShowID", false, function(s) ProfileShow.UserId = s; layoutProfile() end)
GroupProfile:Toggle("ShowFPS", true, function(s) ProfileShow.FPS = s; layoutProfile() end)
layoutProfile()
local GroupLang = SettingsTab:NewSecction("Language:")
GroupLang:Dropdown("Select", {"English", "Russian", "Ukrainian"}, function(text)
    CurrentLang = text
    UpdateLanguage()
end)
local Unloaded = false
local cleanupList = {}
local function addCleanup(fn) table.insert(cleanupList, fn) end
GroupMenu:Keybind("MenuKey", Enum.KeyCode.M, function()
    if Unloaded then return end
    if input:GetFocusedTextBox() then return end
    pcall(function()
        if win and win.container and win.container.Parent then
            win.container.Enabled = not win.container.Enabled
        end
    end)
end)
GroupMenu:Button("Unload", function()
    Unloaded = true
    for _, fn in ipairs(cleanupList) do pcall(fn) end
    if win and win.container then win.container:Destroy() end
    if VisualGuiContainer then VisualGuiContainer:Destroy() end
end)
local GroupInfo = SettingsTab:NewSecction("Info")
local DiscordButton = utility:Create("ImageButton", {
    Name = "DiscordButton",
    Parent = GroupInfo.container,
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Size = UDim2.new(1, 0, 0, 34),
    ZIndex = 2,
    Image = "rbxassetid://5028857472",
    ImageColor3 = Color3.fromRGB(88, 101, 242),
    ScaleType = Enum.ScaleType.Slice,
    SliceCenter = Rect.new(2, 2, 298, 298)
}, {
    utility:Create("ImageLabel", {
        Name = "Icon",
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0.5, 0),
        Size = UDim2.new(0, 20, 0, 20),
        ZIndex = 3,
        Image = "rbxassetid://72681839393829",
        ScaleType = Enum.ScaleType.Fit
    }),
    utility:Create("TextLabel", {
        Name = "Title",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 38, 0, 0),
        Size = UDim2.new(1, -48, 1, 0),
        ZIndex = 3,
        Font = Enum.Font.GothamBold,
        Text = "Discord Server",
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left
    })
})
table.insert(GroupInfo.modules, DiscordButton)
RegisterLocal(DiscordButton.Title, "Discord")
local discordDebounce = false
DiscordButton.MouseButton1Click:Connect(function()
    if discordDebounce then return end
    discordDebounce = true
    utility:Pop(DiscordButton, 10)
    task.wait(0.2)
    if setclipboard then setclipboard("https://discord.gg/4EN6HxXdbV") end
    win:Notify("Terminator1", "Discord link copied")
    discordDebounce = false
end)
GroupInfo:Button("Version", function() end)
GroupInfo:Button("Created", function() end)
for _, sec in ipairs({GroupMenu, GroupProfile, GroupLang, GroupInfo}) do
    sec.container.Title.TextColor3 = Color3.new(1, 1, 1)
    for _, m in ipairs(sec.modules) do
        if m.Name == "Button" and m:FindFirstChild("Title") then
            m.ImageColor3 = Color3.new(1, 1, 1)
            m.Title.TextColor3 = Color3.fromRGB(25, 25, 25)
            m.Title.TextTransparency = 0
        end
    end
end
local RuntimeData = {
    trackedEntities = {},
    entityHumanoids = {},
    trackedDrones = {},
    cachedRoster = {},
    cachedDrones = {},
    localRootPart = nil,
    roleRoot = nil,
    myRole = nil,
    sideMap = {},
    mySide = nil,
    droneCount = 0,
    maxDroneDistance = 15000,
    lastRefresh = 0,
}
getgenv().TerminatorRuntimeData = RuntimeData
local ColorConfig = {
    HealthColor = Color3.fromRGB(0, 255, 100),
    TextTitleColor = Color3.fromRGB(255, 255, 255),
    TextSubColor = Color3.fromRGB(210, 210, 210),
}
local VisualGuiContainer = Instance.new("ScreenGui")
VisualGuiContainer.Name = "RenderMesh_" .. tostring(math.random(100000, 999999))
VisualGuiContainer.ResetOnSpawn = false
VisualGuiContainer.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
VisualGuiContainer.DisplayOrder = 999
VisualGuiContainer.IgnoreGuiInset = false
pcall(function() VisualGuiContainer.Parent = CoreGuiService end)
if not VisualGuiContainer.Parent then VisualGuiContainer.Parent = LocalP:WaitForChild("PlayerGui") end
addCleanup(function() VisualGuiContainer:Destroy() end)
local function getSelectedFont()
    local fontName = ESPFont.Value or "Code"
    return Enum.Font[fontName] or Enum.Font.Code
end
local function getPrimaryPartSafe(model)
    if not model or not model:IsA("Model") then return nil end
    return model:FindFirstChild("HumanoidRootPart")
        or model:FindFirstChild("UpperTorso")
        or model:FindFirstChild("Torso")
        or model:FindFirstChild("Head")
        or model.PrimaryPart
        or model:FindFirstChildWhichIsA("BasePart")
end
local function isLocalModel(model)
    if not model then return false end
    local myChar = LocalP.Character
    if model == myChar then return true end
    if myChar and (model:IsDescendantOf(myChar) or myChar:IsDescendantOf(model)) then return true end
    if model.Name == LocalP.Name then return true end
    local okp, plr = pcall(function() return PlayerService:GetPlayerFromCharacter(model) end)
    return okp and plr == LocalP
end
local COLOR_DEFENDERS = Color3.fromRGB(0, 0, 255)
local COLOR_ATTACKERS = Color3.fromRGB(255, 0, 0)
local function isFlip()
    return Toggles.FlipColors and Toggles.FlipColors.Value or false
end
local function classifyFaction(name)
    local n = string.lower(tostring(name or ""))
    if n == "" then return nil end
    local isDef = n:find("defend", 1, true) or n:find("defens", 1, true)
        or n:find("защит", 1, true) or n:find("син", 1, true)
        or n:find("%f[%a]blue%f[%A]") or n:find("%f[%a]def%f[%A]")
    local isAtt = n:find("attack", 1, true) or n:find("assault", 1, true)
        or n:find("атак", 1, true) or n:find("красн", 1, true)
        or n:find("%f[%a]red%f[%A]") or n:find("%f[%a]att%f[%A]")
    if isDef and not isAtt then return "Defenders" end
    if isAtt and not isDef then return "Attackers" end
    return nil
end
local function oppositeFaction(f)
    if f == "Defenders" then return "Attackers" end
    if f == "Attackers" then return "Defenders" end
    return nil
end
local function getFactionColor(faction, isAlly)
    local def, att = COLOR_DEFENDERS, COLOR_ATTACKERS
    if isFlip() then def, att = att, def end
    if faction == "Defenders" then return def end
    if faction == "Attackers" then return att end
    return isAlly and def or att
end
local function readFactionFromInstance(inst)
    local f = classifyFaction(inst.Name)
    if f then return f end
    local ok, attrs = pcall(function() return inst:GetAttributes() end)
    if ok and attrs then
        for _, v in pairs(attrs) do
            if type(v) == "string" then
                f = classifyFaction(v)
                if f then return f end
            end
        end
    end
    for _, c in ipairs(inst:GetChildren()) do
        if c:IsA("StringValue") then
            local cn = string.lower(c.Name)
            if cn:find("team", 1, true) or cn:find("role", 1, true)
                or cn:find("side", 1, true) or cn:find("faction", 1, true) then
                f = classifyFaction(c.Value)
                if f then return f end
            end
        end
    end
    return nil
end
local function getManualSide()
    local v = MySide.Value
    if v == "Defenders" or v == "Attackers" then
        if isFlip() then return oppositeFaction(v) end
        return v
    end
    return nil
end
local function resolveSides(root, myRole)
    local map, containers = {}, {}
    for _, c in ipairs(root:GetChildren()) do
        if c:IsA("Model") or c:IsA("Folder") then
            containers[#containers + 1] = c
            map[c] = readFactionFromInstance(c)
        end
    end
    local manual = getManualSide()
    local mySide = manual
    if not mySide and myRole then mySide = map[myRole] end
    if not mySide then
        for _, c in ipairs(containers) do
            if c ~= myRole and map[c] then
                mySide = oppositeFaction(map[c])
                break
            end
        end
    end
    if not mySide then
        local t = LocalP.Team
        if t then mySide = classifyFaction(t.Name) end
        if not mySide then
            local okc, tcName = pcall(function() return LocalP.TeamColor.Name end)
            if okc then mySide = classifyFaction(tcName) end
        end
    end
    if mySide and myRole then
        map[myRole] = mySide
        for _, c in ipairs(containers) do
            if c ~= myRole and (manual or not map[c]) then
                map[c] = oppositeFaction(mySide)
            end
        end
    end
    RuntimeData.mySide = mySide
    return map
end
local function isRoleContainer(inst)
    return inst and (inst:IsA("Model") or inst:IsA("Folder"))
end
local function findRoleRoot()
    local myChar = LocalP.Character
    if myChar and isRoleContainer(myChar.Parent) and myChar.Parent.Parent
        and myChar.Parent.Parent ~= WorkspaceService then
        RuntimeData.myRole = myChar.Parent
        RuntimeData.roleRoot = myChar.Parent.Parent
        return RuntimeData.roleRoot
    end
    local root = RuntimeData.roleRoot
    if root and root.Parent then
        for _, container in ipairs(root:GetChildren()) do
            if isRoleContainer(container) and container:FindFirstChild(LocalP.Name) then
                RuntimeData.myRole = container
                return root
            end
        end
        return root
    end
    return nil
end
local function nameLooksLikeDrone(n)
    n = string.lower(tostring(n or ""))
    return n:find("drone", 1, true) ~= nil or n:find("fpv", 1, true) ~= nil
end
local function isDroneModel(model)
    if not model or not model:IsA("Model") then return false end
    if model:FindFirstChildOfClass("Humanoid") then return false end
    if model:FindFirstChild("Rotators") or model:FindFirstChild("explosive") then return true end
    return nameLooksLikeDrone(model.Name)
end
local function getDronePart(model)
    local r = model:FindFirstChild("Rotators")
    if r then
        local br = r:FindFirstChild("Rotator_BR") or r:FindFirstChild("Rotator_BL")
            or r:FindFirstChild("Rotator_FR") or r:FindFirstChild("Rotator_FL")
        if br and br:IsA("BasePart") then return br end
    end
    local ex = model:FindFirstChild("explosive")
    if ex then
        local e = ex:FindFirstChild("Explosive")
        if e and e:IsA("BasePart") then return e end
    end
    if model.PrimaryPart then return model.PrimaryPart end
    for _, c in ipairs(model:GetDescendants()) do
        if c:IsA("BasePart") then return c end
    end
    return nil
end
local droneCandidates = {}
local function considerDroneCandidate(inst)
    local model
    if inst:IsA("Model") then
        model = inst
    elseif inst.Name == "Rotators" or inst.Name == "explosive" then
        model = inst.Parent
    end
    if model and model:IsA("Model") and isDroneModel(model) then
        droneCandidates[model] = true
    end
end
local function fullDroneScan()
    local debrisFolder = WorkspaceService:FindFirstChild("debris")
    local droppedFolder = debrisFolder and debrisFolder:FindFirstChild("dropped")
    local searchIn = droppedFolder or debrisFolder or WorkspaceService
    for _, inst in ipairs(searchIn:GetChildren()) do
        pcall(considerDroneCandidate, inst)
    end
end
pcall(function()
    WorkspaceService.DescendantAdded:Connect(function(inst)
        pcall(considerDroneCandidate, inst)
    end)
end)
local function findDroneOwner(model)
    local owner
    for _, key in ipairs({ "Owner", "OwnerName", "owner", "Player", "PlayerName" }) do
        local v = model:GetAttribute(key)
        if v ~= nil then owner = v break end
    end
    if owner == nil then
        for _, key in ipairs({ "Owner", "OwnerName", "Player", "Pilot" }) do
            local c = model:FindFirstChild(key)
            if c and (c:IsA("StringValue") or c:IsA("ObjectValue") or c:IsA("IntValue")) then
                owner = c.Value
                break
            end
        end
    end
    if typeof(owner) == "Instance" then
        return owner:IsA("Player") and owner or PlayerService:GetPlayerFromCharacter(owner)
    elseif type(owner) == "string" then
        return PlayerService:FindFirstChild(owner)
    elseif type(owner) == "number" then
        return PlayerService:GetPlayerByUserId(owner)
    end
    return nil
end
local lastFullDroneScan = 0
local function scanDrones()
    local now = tick()
    if now - lastFullDroneScan > 5 then
        lastFullDroneScan = now
        pcall(fullDroneScan)
    end
    local root = findRoleRoot()
    local myChar = LocalP.Character
    local myRole = (myChar and myChar.Parent) or RuntimeData.myRole
    if root and root.Parent then
        for _, c in ipairs(root:GetChildren()) do
            if c:IsA("Model") or c:IsA("Folder") then
                for _, m in ipairs(c:GetChildren()) do
                    if m:IsA("Model") and not m:FindFirstChildOfClass("Humanoid")
                        and (isDroneModel(m) or m:FindFirstChild("Base")) then
                        droneCandidates[m] = true
                    end
                end
            end
        end
    end
    local sideMap = RuntimeData.sideMap
    local drones = {}
    for model in pairs(droneCandidates) do
        if not model.Parent or not model:IsDescendantOf(WorkspaceService) then
            droneCandidates[model] = nil
        else
            local part = getDronePart(model)
            if part then
                local container
                if root then
                    local cur = model.Parent
                    while cur and cur.Parent do
                        if cur.Parent == root then container = cur break end
                        cur = cur.Parent
                    end
                end
                local isMine, faction = false, nil
                if container then
                    isMine = (container == myRole)
                    faction = sideMap[container]
                else
                    local ownerPlayer = findDroneOwner(model)
                    if ownerPlayer then
                        if ownerPlayer == LocalP then
                            isMine = true
                            faction = RuntimeData.mySide
                        else
                            local oc = ownerPlayer.Character and ownerPlayer.Character.Parent
                            if oc then
                                isMine = (oc == myRole)
                                faction = sideMap[oc]
                            end
                        end
                    end
                end
                drones[model] = {
                    model = model,
                    part = part,
                    isMyTeam = isMine,
                    faction = faction,
                    color = getFactionColor(faction, isMine),
                }
            end
        end
    end
    RuntimeData.cachedDrones = drones
    RuntimeData.droneCount = 0
    for _ in pairs(drones) do RuntimeData.droneCount = RuntimeData.droneCount + 1 end
end
local function performDeepScan()
    local currentLocalChar = LocalP.Character
    local tempMap = RuntimeData.cachedRoster
    for k in pairs(tempMap) do tempMap[k] = nil end
    local root = findRoleRoot()
    if root then
        local myRole = RuntimeData.myRole
        RuntimeData.sideMap = resolveSides(root, myRole)
        for _, roleContainer in ipairs(root:GetChildren()) do
            if roleContainer:IsA("Model") or roleContainer:IsA("Folder") then
                local isMyTeam = (roleContainer == myRole)
                local faction = RuntimeData.sideMap[roleContainer]
                local strictColor = getFactionColor(faction, isMyTeam)
                for _, obj in ipairs(roleContainer:GetChildren()) do
                    if obj:IsA("Model") and obj ~= currentLocalChar and not isLocalModel(obj) then
                        local humanoid = obj:FindFirstChildOfClass("Humanoid")
                        if humanoid and humanoid.Health > 0 then
                            local rootPart = getPrimaryPartSafe(obj)
                            if rootPart then
                                tempMap[rootPart] = {
                                    char = obj, hum = humanoid,
                                    isAlly = isMyTeam, faction = faction, color = strictColor
                                }
                            end
                        end
                    end
                end
            end
        end
        return
    end
    for _, plr in ipairs(PlayerService:GetPlayers()) do
        local obj = plr.Character
        if obj and obj ~= currentLocalChar and not isLocalModel(obj) then
            local humanoid = obj:FindFirstChildOfClass("Humanoid")
            if humanoid and humanoid.Health > 0 then
                local rootPart = getPrimaryPartSafe(obj)
                if rootPart then
                    local isAlly = (plr.Team ~= nil and LocalP.Team ~= nil and plr.Team == LocalP.Team)
                    local manual = getManualSide()
                    local faction
                    if manual then
                        faction = isAlly and manual or oppositeFaction(manual)
                    else
                        faction = plr.Team and classifyFaction(plr.Team.Name) or nil
                        if not faction then
                            local okc, tcName = pcall(function() return plr.TeamColor.Name end)
                            if okc then faction = classifyFaction(tcName) end
                        end
                    end
                    tempMap[rootPart] = {
                        char = obj, hum = humanoid, isAlly = isAlly,
                        faction = faction, color = getFactionColor(faction, isAlly)
                    }
                end
            end
        end
    end
end
local EntityCollector = {}
local OnRoleChanged = nil
function EntityCollector.update()
    performDeepScan()
    local roleKey = tostring(RuntimeData.mySide) .. "|" .. tostring(RuntimeData.myRole)
    if RuntimeData.lastRoleKey ~= nil and RuntimeData.lastRoleKey ~= roleKey and OnRoleChanged then
        pcall(OnRoleChanged)
    end
    RuntimeData.lastRoleKey = roleKey
    local okD = pcall(scanDrones)
    if not okD then RuntimeData.cachedDrones = {}; RuntimeData.droneCount = 0 end
    local localChar = LocalP.Character
    RuntimeData.localRootPart = localChar and getPrimaryPartSafe(localChar)
    local tMap, hMap = RuntimeData.trackedEntities, RuntimeData.entityHumanoids
    for k in pairs(tMap) do tMap[k] = nil end
    for k in pairs(hMap) do hMap[k] = nil end
    for rootPart, data in pairs(RuntimeData.cachedRoster) do
        if data.char ~= localChar and not isLocalModel(data.char) and data.char.Parent
            and rootPart ~= RuntimeData.localRootPart then
            tMap[rootPart] = { char = data.char, isAlly = data.isAlly, faction = data.faction, color = data.color }
            hMap[rootPart] = data.hum
        end
    end
    local dMap = RuntimeData.trackedDrones
    for k in pairs(dMap) do dMap[k] = nil end
    for model, info in pairs(RuntimeData.cachedDrones) do
        if info.part and info.part.Parent then
            dMap[info.part] = { model = model, isMyTeam = info.isMyTeam, faction = info.faction, color = info.color }
        end
    end
end
local CustomRenderer = { registry = {}, droneRegistry = {} }
local function calculateBoundingCorners(modelOrPart, camera)
    if not modelOrPart or not modelOrPart.Parent then return nil end
    local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
    local rendered = false
    local partsToScan = {}
    if modelOrPart:IsA("Model") then
        for _, c in ipairs(modelOrPart:GetChildren()) do
            if c:IsA("BasePart") then partsToScan[#partsToScan + 1] = c end
        end
    elseif modelOrPart:IsA("BasePart") then
        partsToScan[1] = modelOrPart
    end
    if #partsToScan == 0 then return nil end
    for _, part in ipairs(partsToScan) do
        local cframe, size = part.CFrame, part.Size
        local extents = size * 0.5
        local points = {
            cframe * Vector3.new(-extents.X, -extents.Y, -extents.Z),
            cframe * Vector3.new(-extents.X,  extents.Y, -extents.Z),
            cframe * Vector3.new( extents.X, -extents.Y, -extents.Z),
            cframe * Vector3.new( extents.X,  extents.Y, -extents.Z),
            cframe * Vector3.new(-extents.X, -extents.Y,  extents.Z),
            cframe * Vector3.new(-extents.X,  extents.Y,  extents.Z),
            cframe * Vector3.new( extents.X, -extents.Y,  extents.Z),
            cframe * Vector3.new( extents.X,  extents.Y,  extents.Z),
        }
        for _, pt in ipairs(points) do
            local screenVector, onScreen = camera:WorldToViewportPoint(pt)
            if onScreen and screenVector.Z > 0 then
                rendered = true
                if screenVector.X < minX then minX = screenVector.X end
                if screenVector.X > maxX then maxX = screenVector.X end
                if screenVector.Y < minY then minY = screenVector.Y end
                if screenVector.Y > maxY then maxY = screenVector.Y end
            end
        end
    end
    if not rendered then return nil end
    return minX, minY, maxX, maxY
end
local function createSegmentLine()
    local line = Instance.new("Frame", VisualGuiContainer)
    line.BackgroundColor3 = Color3.fromRGB(240, 240, 255)
    line.BorderSizePixel = 0
    line.AnchorPoint = Vector2.new(0, 0.5)
    line.Size = UDim2.new(0, 0, 0, 2)
    line.ZIndex = 5
    line.Visible = false
    local stroke = Instance.new("UIStroke", line)
    stroke.Thickness = 1
    stroke.Color = Color3.new(0, 0, 0)
    return line
end
local function adjustLineParameters(lineInstance, x1, y1, x2, y2, color)
    local diffX, diffY = x2 - x1, y2 - y1
    local length = math.sqrt(diffX*diffX + diffY*diffY)
    if length < 1 then lineInstance.Visible = false; return end
    lineInstance.Position = UDim2.new(0, x1, 0, y1)
    lineInstance.Size = UDim2.new(0, length, 0, 2)
    lineInstance.Rotation = math.deg(math.atan2(diffY, diffX))
    if color then lineInstance.BackgroundColor3 = color end
    lineInstance.Visible = true
end
local function bonePart(model, name)
    local p = model:FindFirstChild(name)
    if p and p:IsA("BasePart") then return p end
    return nil
end
local function getSkeletonSegmentsLegacy(model)
    local segs = {}
    local function add(a, b) if a and b then segs[#segs + 1] = { a, b } end end
    local head = bonePart(model, "Head")
    local headBottom = head and (head.CFrame * Vector3.new(0, -head.Size.Y * 0.5, 0)) or nil
    local ut, lt = bonePart(model, "UpperTorso"), bonePart(model, "LowerTorso")
    if ut and lt then
        local neck = ut.CFrame * Vector3.new(0, ut.Size.Y * 0.5 - 0.1, 0)
        local pelvis = lt.Position
        add(headBottom, neck); add(neck, pelvis)
        local function chain(rootPos, names)
            local prev = rootPos
            for _, n in ipairs(names) do
                local part = bonePart(model, n)
                if not part then break end
                add(prev, part.Position)
                prev = part.Position
            end
        end
        chain(neck, {"LeftUpperArm", "LeftLowerArm", "LeftHand"})
        chain(neck, {"RightUpperArm", "RightLowerArm", "RightHand"})
        chain(pelvis, {"LeftUpperLeg", "LeftLowerLeg", "LeftFoot"})
        chain(pelvis, {"RightUpperLeg", "RightLowerLeg", "RightFoot"})
    else
        local torso = bonePart(model, "Torso")
        if torso then
            local sx, sy = torso.Size.X * 0.5, torso.Size.Y * 0.5
            local neck = torso.CFrame * Vector3.new(0, sy, 0)
            local pelvis = torso.CFrame * Vector3.new(0, -sy, 0)
            add(headBottom, neck); add(neck, pelvis)
            local function arm(name, sign)
                local a = bonePart(model, name)
                if a then
                    local shoulder = torso.CFrame * Vector3.new(sign * sx, sy - 0.2, 0)
                    add(neck, shoulder)
                    add(shoulder, a.CFrame * Vector3.new(0, -a.Size.Y * 0.5 + 0.2, 0))
                end
            end
            local function leg(name, sign)
                local l = bonePart(model, name)
                if l then
                    local hip = torso.CFrame * Vector3.new(sign * sx * 0.5, -sy, 0)
                    add(pelvis, hip)
                    add(hip, l.CFrame * Vector3.new(0, -l.Size.Y * 0.5 + 0.2, 0))
                end
            end
            arm("Left Arm", -1); arm("Right Arm", 1)
            leg("Left Leg", -1); leg("Right Leg", 1)
        end
    end
    return segs
end
local function getSkeletonSegments(model)
    local segs = {}
    local function add(a, b) if a and b then segs[#segs + 1] = { a, b } end end
    local function chain(...)
        local prev
        for i = 1, select("#", ...) do
            local p = select(i, ...)
            if p then
                if prev then add(prev, p) end
                prev = p
            end
        end
    end
    local function J(part, name)
        if not part then return nil end
        local j = part:FindFirstChild(name)
        if j and j:IsA("Motor6D") and j.Part0 and j.Part0.Parent then
            return (j.Part0.CFrame * j.C0).Position
        end
        return nil
    end
    local function tip(part)
        if not part then return nil end
        return part.CFrame * Vector3.new(0, -part.Size.Y * 0.5, 0)
    end
    local ut, lt = bonePart(model, "UpperTorso"), bonePart(model, "LowerTorso")
    if ut and lt then
        local head = bonePart(model, "Head")
        local neck = J(head, "Neck") or (ut.CFrame * Vector3.new(0, ut.Size.Y * 0.5, 0))
        local waist = J(ut, "Waist")
        local pelvis = J(lt, "Root") or lt.Position
        if waist then
            add(neck, waist)
            add(waist, pelvis)
        else
            add(neck, pelvis)
        end
        for _, side in ipairs({ "Left", "Right" }) do
            local hand = bonePart(model, side .. "Hand")
            local foot = bonePart(model, side .. "Foot")
            chain(
                neck,
                J(bonePart(model, side .. "UpperArm"), side .. "Shoulder"),
                J(bonePart(model, side .. "LowerArm"), side .. "Elbow"),
                J(hand, side .. "Wrist"),
                tip(hand)
            )
            chain(
                pelvis,
                J(bonePart(model, side .. "UpperLeg"), side .. "Hip"),
                J(bonePart(model, side .. "LowerLeg"), side .. "Knee"),
                J(foot, side .. "Ankle"),
                tip(foot)
            )
        end
    else
        local torso = bonePart(model, "Torso")
        if torso then
            local neck = J(torso, "Neck") or (torso.CFrame * Vector3.new(0, torso.Size.Y * 0.5, 0))
            local pelvis = torso.CFrame * Vector3.new(0, -torso.Size.Y * 0.5, 0)
            add(neck, pelvis)
            for _, side in ipairs({ "Left", "Right" }) do
                chain(neck, J(torso, side .. " Shoulder"), tip(bonePart(model, side .. " Arm")))
                chain(pelvis, J(torso, side .. " Hip"), tip(bonePart(model, side .. " Leg")))
            end
        end
    end
    if #segs < 4 then
        return getSkeletonSegmentsLegacy(model)
    end
    return segs
end
local function healthGradient(p)
    p = math.clamp(p, 0, 1)
    if p > 0.5 then
        return Color3.fromRGB(255, 220, 0):Lerp(Color3.fromRGB(0, 255, 100), (p - 0.5) * 2)
    end
    return Color3.fromRGB(255, 40, 40):Lerp(Color3.fromRGB(255, 220, 0), p * 2)
end
function CustomRenderer.Allocate(rootPart)
    if CustomRenderer.registry[rootPart] then return end
    local boxFrame = Instance.new("Frame", VisualGuiContainer)
    boxFrame.BackgroundTransparency = 1
    boxFrame.BorderSizePixel = 0
    boxFrame.Visible = false
    boxFrame.ZIndex = 3
    local strokeUI = Instance.new("UIStroke", boxFrame)
    strokeUI.Thickness = 1.5
    local nameText = Instance.new("TextLabel", VisualGuiContainer)
    nameText.BackgroundTransparency = 1
    nameText.Font = getSelectedFont()
    nameText.TextSize = 12
    nameText.TextColor3 = ColorConfig.TextTitleColor
    nameText.TextStrokeTransparency = 0
    nameText.TextStrokeColor3 = Color3.new(0,0,0)
    nameText.Size = UDim2.new(0, 200, 0, 16)
    nameText.TextXAlignment = Enum.TextXAlignment.Center
    nameText.Visible = false
    nameText.ZIndex = 4
    local distText = Instance.new("TextLabel", VisualGuiContainer)
    distText.BackgroundTransparency = 1
    distText.Font = getSelectedFont()
    distText.TextSize = 11
    distText.TextColor3 = ColorConfig.TextSubColor
    distText.TextStrokeTransparency = 0
    distText.TextStrokeColor3 = Color3.new(0,0,0)
    distText.Size = UDim2.new(0, 200, 0, 14)
    distText.TextXAlignment = Enum.TextXAlignment.Center
    distText.Visible = false
    distText.ZIndex = 4
    local healthText = Instance.new("TextLabel", VisualGuiContainer)
    healthText.BackgroundTransparency = 1
    healthText.Font = getSelectedFont()
    healthText.TextSize = 11
    healthText.TextColor3 = ColorConfig.HealthColor
    healthText.TextStrokeTransparency = 0
    healthText.TextStrokeColor3 = Color3.new(0,0,0)
    healthText.Size = UDim2.new(0, 200, 0, 14)
    healthText.TextXAlignment = Enum.TextXAlignment.Center
    healthText.Visible = false
    healthText.ZIndex = 4
    local healthBarBg = Instance.new("Frame", VisualGuiContainer)
    healthBarBg.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
    healthBarBg.BackgroundTransparency = 0.25
    healthBarBg.BorderSizePixel = 0
    healthBarBg.Visible = false
    healthBarBg.ZIndex = 3
    local bgStroke = Instance.new("UIStroke", healthBarBg)
    bgStroke.Thickness = 1
    bgStroke.Color = Color3.new(0, 0, 0)
    local healthBarFill = Instance.new("Frame", healthBarBg)
    healthBarFill.BackgroundColor3 = ColorConfig.HealthColor
    healthBarFill.BorderSizePixel = 0
    healthBarFill.Position = UDim2.new(0, 1, 0, 1)
    healthBarFill.Size = UDim2.new(1, -2, 1, -2)
    healthBarFill.ZIndex = 4
    for _, frac in ipairs({ 0.25, 0.5, 0.75 }) do
        local tick = Instance.new("Frame", healthBarBg)
        tick.BackgroundColor3 = Color3.new(0, 0, 0)
        tick.BackgroundTransparency = 0.2
        tick.BorderSizePixel = 0
        tick.AnchorPoint = Vector2.new(0, 0.5)
        tick.Position = UDim2.new(0, 0, frac, 0)
        tick.Size = UDim2.new(1, 0, 0, 1)
        tick.ZIndex = 5
    end
    local healthNum = Instance.new("TextLabel", VisualGuiContainer)
    healthNum.BackgroundTransparency = 1
    healthNum.Font = getSelectedFont()
    healthNum.TextSize = 10
    healthNum.TextStrokeTransparency = 0
    healthNum.TextStrokeColor3 = Color3.new(0, 0, 0)
    healthNum.Size = UDim2.new(0, 30, 0, 10)
    healthNum.TextXAlignment = Enum.TextXAlignment.Right
    healthNum.Visible = false
    healthNum.ZIndex = 5
    local headCircle = Instance.new("Frame", VisualGuiContainer)
    headCircle.BackgroundTransparency = 1
    headCircle.BorderSizePixel = 0
    headCircle.AnchorPoint = Vector2.new(0.5, 0.5)
    headCircle.Visible = false
    headCircle.ZIndex = 5
    local headCorner = Instance.new("UICorner", headCircle)
    headCorner.CornerRadius = UDim.new(1, 0)
    local headStroke = Instance.new("UIStroke", headCircle)
    headStroke.Thickness = 1.5
    local highlight = Instance.new("Highlight")
    highlight.Name = "ESPGlow"
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.OutlineTransparency = 0
    highlight.Enabled = false
    local bonesPool = {}
    for i = 1, 20 do bonesPool[i] = createSegmentLine() end
    CustomRenderer.registry[rootPart] = {
        Box = boxFrame, Stroke = strokeUI, Name = nameText,
        Distance = distText, HealthText = healthText,
        HealthBg = healthBarBg, HealthFill = healthBarFill, HealthNum = healthNum,
        HeadCircle = headCircle, HeadStroke = headStroke, HealthSmooth = nil, Bones = bonesPool,
        Glow = highlight, Tracer = createSegmentLine(),
    }
end
function CustomRenderer.AllocateDrone(rootPart)
    if CustomRenderer.droneRegistry[rootPart] then return end
    local boxFrame = Instance.new("Frame", VisualGuiContainer)
    boxFrame.BackgroundTransparency = 1
    boxFrame.BorderSizePixel = 0
    boxFrame.Visible = false
    boxFrame.ZIndex = 3
    local strokeUI = Instance.new("UIStroke", boxFrame)
    strokeUI.Thickness = 1.5
    local nameText = Instance.new("TextLabel", VisualGuiContainer)
    nameText.BackgroundTransparency = 1
    nameText.Font = getSelectedFont()
    nameText.TextSize = 12
    nameText.TextColor3 = ColorConfig.TextTitleColor
    nameText.TextStrokeTransparency = 0
    nameText.TextStrokeColor3 = Color3.new(0,0,0)
    nameText.Size = UDim2.new(0, 200, 0, 16)
    nameText.TextXAlignment = Enum.TextXAlignment.Center
    nameText.Text = "[FPV Drone]"
    nameText.Visible = false
    nameText.ZIndex = 4
    local distText = Instance.new("TextLabel", VisualGuiContainer)
    distText.BackgroundTransparency = 1
    distText.Font = getSelectedFont()
    distText.TextSize = 11
    distText.TextColor3 = ColorConfig.TextSubColor
    distText.TextStrokeTransparency = 0
    distText.TextStrokeColor3 = Color3.new(0,0,0)
    distText.Size = UDim2.new(0, 200, 0, 14)
    distText.TextXAlignment = Enum.TextXAlignment.Center
    distText.Visible = false
    distText.ZIndex = 4
    CustomRenderer.droneRegistry[rootPart] = {Box = boxFrame, Stroke = strokeUI, Name = nameText, Dist = distText}
end
function CustomRenderer.HideAll(elements)
    if not elements then return end
    if elements.Box then elements.Box.Visible = false end
    if elements.Name then elements.Name.Visible = false end
    if elements.Dist then elements.Dist.Visible = false end
    if elements.Distance then elements.Distance.Visible = false end
    if elements.HealthText then elements.HealthText.Visible = false end
    if elements.HealthBg then elements.HealthBg.Visible = false end
    if elements.HealthNum then elements.HealthNum.Visible = false end
    if elements.HeadCircle then elements.HeadCircle.Visible = false end
    if elements.Glow then elements.Glow.Enabled = false end
    if elements.Tracer then elements.Tracer.Visible = false end
    if elements.Bones then for _, line in ipairs(elements.Bones) do line.Visible = false end end
end
function CustomRenderer.ClearNode(rootPart)
    local node = CustomRenderer.registry[rootPart]
    if not node then return end
    pcall(function()
        node.Box:Destroy(); node.Name:Destroy(); node.Distance:Destroy()
        node.HealthText:Destroy(); node.HealthBg:Destroy()
        node.HealthNum:Destroy(); node.HeadCircle:Destroy()
        if node.Glow then node.Glow:Destroy() end
        if node.Tracer then node.Tracer:Destroy() end
        for _, line in ipairs(node.Bones) do line:Destroy() end
    end)
    CustomRenderer.registry[rootPart] = nil
end
function CustomRenderer.ClearDroneNode(rootPart)
    local node = CustomRenderer.droneRegistry[rootPart]
    if not node then return end
    pcall(function()
        node.Box:Destroy(); node.Name:Destroy()
        if node.Dist then node.Dist:Destroy() end
    end)
    CustomRenderer.droneRegistry[rootPart] = nil
end
function CustomRenderer.ClearAll()
    for rootPart in pairs(CustomRenderer.registry) do CustomRenderer.ClearNode(rootPart) end
    for rootPart in pairs(CustomRenderer.droneRegistry) do CustomRenderer.ClearDroneNode(rootPart) end
end
function CustomRenderer.RenderEntity(node, rootPart, characterModel, camera, globalInsetY, distVal, humanoidObj, entityData)
    local minX, minY, maxX, maxY = calculateBoundingCorners(characterModel, camera)
    if not minX then CustomRenderer.HideAll(node); return false end
    local currentFont = getSelectedFont()
    minY = minY + globalInsetY
    maxY = maxY + globalInsetY
    local boxWidth = maxX - minX
    local boxHeight = maxY - minY
    local midX = (minX + maxX) * 0.5
    local themeColor = entityData.color or Color3.fromRGB(255, 255, 255)
    if Toggles.ToggleGlow.Value then
        if node.Glow then
            local transVal = (glowTransparency.Value or 50) / 100
            node.Glow.FillTransparency = transVal
            node.Glow.FillColor = themeColor
            node.Glow.OutlineColor = themeColor
            node.Glow.Adornee = characterModel
            node.Glow.Parent = characterModel
            node.Glow.Enabled = true
        end
    else
        if node.Glow then node.Glow.Enabled = false end
    end
    if Toggles.ToggleBox.Value and boxWidth > 2 and boxHeight > 2 then
        node.Box.Position = UDim2.new(0, minX, 0, minY)
        node.Box.Size = UDim2.new(0, boxWidth, 0, boxHeight)
        node.Stroke.Color = themeColor
        node.Box.Visible = true
    else
        node.Box.Visible = false
    end
    if Toggles.ToggleName.Value then
        local playerObj = PlayerService:GetPlayerFromCharacter(characterModel)
        node.Name.Font = currentFont
        node.Name.Text = playerObj and playerObj.Name or characterModel.Name
        node.Name.Position = UDim2.new(0, midX - 100, 0, minY - 18)
        node.Name.TextColor3 = themeColor
        node.Name.Visible = true
    else
        node.Name.Visible = false
    end
    if Toggles.ToggleHealth.Value and humanoidObj then
        local maxHp = (humanoidObj.MaxHealth and humanoidObj.MaxHealth > 0) and humanoidObj.MaxHealth or 100
        local hp = math.clamp(humanoidObj.Health or maxHp, 0, maxHp)
        local healthPct = hp / maxHp
        local hpColor = healthGradient(healthPct)
        local hStyle = HealthStyle.Value or "Text"
        if hStyle == "Text" then
            node.HealthText.Font = currentFont
            node.HealthText.Text = string.format("HP: %d/%d", math.floor(hp), math.floor(maxHp))
            node.HealthText.TextColor3 = hpColor
            local nameOffset = Toggles.ToggleName.Value and 34 or 18
            node.HealthText.Position = UDim2.new(0, midX - 100, 0, minY - nameOffset)
            node.HealthText.Visible = true
            node.HealthBg.Visible = false
            node.HealthNum.Visible = false
        else
            local barW = math.clamp(math.floor(boxWidth * 0.08), 3, 5)
            local barH = math.max(boxHeight, 10)
            local barX = minX - barW - 4
            node.HealthSmooth = node.HealthSmooth
                and (node.HealthSmooth + (healthPct - node.HealthSmooth) * 0.18)
                or healthPct
            local sp = node.HealthSmooth
            if math.abs(sp - healthPct) < 0.002 then sp = healthPct; node.HealthSmooth = sp end
            local innerH = barH - 2
            local fillH = math.max(0, math.floor(innerH * sp + 0.5))
            node.HealthBg.Position = UDim2.new(0, barX, 0, minY)
            node.HealthBg.Size = UDim2.new(0, barW, 0, barH)
            node.HealthFill.Position = UDim2.new(0, 1, 0, 1 + (innerH - fillH))
            node.HealthFill.Size = UDim2.new(1, -2, 0, fillH)
            node.HealthFill.BackgroundColor3 = healthGradient(sp)
            node.HealthBg.Visible = true
            node.HealthText.Visible = false
            node.HealthNum.Font = currentFont
            node.HealthNum.Text = tostring(math.floor(hp))
            node.HealthNum.TextColor3 = hpColor
            local numY = math.clamp(minY + 1 + (innerH - fillH) - 5, minY - 2, minY + barH - 8)
            node.HealthNum.Position = UDim2.new(0, barX - 33, 0, numY)
            node.HealthNum.Visible = true
        end
    else
        node.HealthText.Visible = false
        node.HealthBg.Visible = false
        node.HealthNum.Visible = false
        node.HealthSmooth = nil
    end
    if Toggles.ToggleDistance.Value then
        node.Distance.Font = currentFont
        node.Distance.Text = string.format("[%dm]", math.floor(distVal))
        node.Distance.Position = UDim2.new(0, midX - 100, 0, maxY + 2)
        node.Distance.Visible = true
    else
        node.Distance.Visible = false
    end
    if Toggles.ToggleSkeleton.Value then
        local skelColor = SkeletonColor.Value or themeColor
        local segs = getSkeletonSegments(characterModel)
        for i = 1, #node.Bones do
            local seg = segs[i]
            if seg then
                local s1 = camera:WorldToViewportPoint(seg[1])
                local s2 = camera:WorldToViewportPoint(seg[2])
                if s1.Z > 0 and s2.Z > 0 then
                    adjustLineParameters(node.Bones[i], s1.X, s1.Y + globalInsetY, s2.X, s2.Y + globalInsetY, skelColor)
                else
                    node.Bones[i].Visible = false
                end
            else
                node.Bones[i].Visible = false
            end
        end
        local head = characterModel:FindFirstChild("Head")
        if head and head:IsA("BasePart") then
            local c = camera:WorldToViewportPoint(head.Position)
            if c.Z > 0 then
                local top = camera:WorldToViewportPoint(head.Position + camera.CFrame.UpVector * (head.Size.Y * 0.5))
                local d = math.max(math.abs(c.Y - top.Y) * 2, 4)
                node.HeadCircle.Size = UDim2.new(0, d, 0, d)
                node.HeadCircle.Position = UDim2.new(0, c.X, 0, c.Y + globalInsetY)
                node.HeadStroke.Color = skelColor
                node.HeadCircle.Visible = true
            else
                node.HeadCircle.Visible = false
            end
        else
            node.HeadCircle.Visible = false
        end
    else
        for _, line in ipairs(node.Bones) do line.Visible = false end
        node.HeadCircle.Visible = false
    end
    if Toggles.ToggleTracers.Value then
        local vs = camera.ViewportSize
        local mode = TracerOrigin.Value or "Bottom"
        local ox = vs.X * 0.5
        local oy
        if mode == "Center" then oy = vs.Y * 0.5 + globalInsetY
        elseif mode == "Top" then oy = 0
        else oy = vs.Y + globalInsetY end
        local tColor = TracerColor.Value or themeColor
        adjustLineParameters(node.Tracer, ox, oy, midX, maxY, tColor)
    else
        node.Tracer.Visible = false
    end
    return true
end
function CustomRenderer.RenderDrone(node, rootPart, droneInfo, camera, globalInsetY, distVal)
    local pos = rootPart.Position
    local sp, onScreen = camera:WorldToViewportPoint(pos)
    if not onScreen or sp.Z <= 0 then CustomRenderer.HideAll(node); return false end
    local currentFont = getSelectedFont()
    local size = math.clamp(1000 / sp.Z, 18, 100)
    local x = sp.X - size/2
    local y = sp.Y - size/2 + globalInsetY
    local themeColor = droneInfo.color or Color3.fromRGB(255, 255, 255)
    node.Box.Position = UDim2.new(0, x, 0, y)
    node.Box.Size = UDim2.new(0, size, 0, size)
    node.Stroke.Color = themeColor
    node.Box.Visible = (not Toggles.DroneBox) or Toggles.DroneBox.Value
    node.Name.Font = currentFont
    node.Name.Position = UDim2.new(0, sp.X - 100, 0, y - 18)
    node.Name.TextColor3 = themeColor
    node.Name.Visible = true
    if Toggles.DroneDistance and Toggles.DroneDistance.Value then
        node.Dist.Font = currentFont
        node.Dist.Position = UDim2.new(0, sp.X - 100, 0, y + size + 2)
        node.Dist.Text = string.format("[%d m]", math.floor(distVal))
        node.Dist.Visible = true
    else
        node.Dist.Visible = false
    end
    return true
end
-- ======================================================================
-- PREVIEW BLOCK START (FIXED WITH DRAG & DROP AND LOCAL PLAYER)
-- ======================================================================
do
    local PANEL_W = 270
    local panel = utility:Create("ImageLabel", {
        Name = "ESPPreviewPanel",
        Parent = win.container.Main,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, -PANEL_W - 10, 0, 0),
        Size = UDim2.new(0, PANEL_W, 1, 0),
        ZIndex = 3,
        Image = "rbxassetid://4641149554",
        ImageColor3 = themes.Background,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(4, 4, 296, 296),
        Visible = false,
    }, {
        utility:Create("ImageLabel", {
            Name = "Glow",
            BackgroundTransparency = 1,
            Position = UDim2.new(0, -15, 0, -15),
            Size = UDim2.new(1, 30, 1, 30),
            ZIndex = 0,
            Image = "rbxassetid://5028857084",
            ImageColor3 = themes.Glow,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(24, 24, 276, 276)
        }),
        utility:Create("TextLabel", {
            Name = "Title",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 32),
            ZIndex = 4,
            Font = Enum.Font.GothamBold,
            Text = Locales[CurrentLang]["Preview:"] or "Preview:",
            TextColor3 = themes.TextColor,
            TextSize = 14
        })
    })
    RegisterLocal(panel.Title, "Preview:")
    
    utility:DraggingEnabled(panel) 

    local stage = Instance.new("Frame")
    stage.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    stage.BorderSizePixel = 0
    stage.Position = UDim2.new(0, 8, 0, 34)
    stage.Size = UDim2.new(1, -16, 1, -42)
    stage.ZIndex = 4
    stage.ClipsDescendants = true
    stage.Active = true 
    stage.Parent = panel
    Instance.new("UICorner", stage).CornerRadius = UDim.new(0, 6)

    local overlay = Instance.new("Frame")
    overlay.BackgroundTransparency = 1
    overlay.BorderSizePixel = 0
    overlay.Size = UDim2.new(1, 0, 1, 0)
    overlay.ZIndex = 6
    overlay.ClipsDescendants = true
    overlay.Parent = stage

    local function mkLabel(size, h)
        local l = Instance.new("TextLabel")
        l.BackgroundTransparency = 1
        l.Font = Enum.Font.Code
        l.TextSize = size
        l.TextColor3 = Color3.new(1, 1, 1)
        l.TextStrokeTransparency = 0
        l.TextStrokeColor3 = Color3.new(0, 0, 0)
        l.Size = UDim2.new(0, 200, 0, h)
        l.TextXAlignment = Enum.TextXAlignment.Center
        l.Visible = false
        l.ZIndex = 8
        l.Parent = overlay
        return l
    end
    
    local function mkLine()
        local line = Instance.new("Frame")
        line.BackgroundColor3 = Color3.new(1, 1, 1)
        line.BorderSizePixel = 0
        line.AnchorPoint = Vector2.new(0, 0.5)
        line.Size = UDim2.new(0, 0, 0, 1.5)
        line.ZIndex = 7
        line.Visible = false
        line.Parent = overlay
        local s = Instance.new("UIStroke", line)
        s.Thickness = 1
        s.Color = Color3.new(0, 0, 0)
        return line
    end

    local box = Instance.new("Frame")
    box.BackgroundTransparency = 1
    box.BorderSizePixel = 0
    box.Visible = false
    box.ZIndex = 7
    box.Parent = overlay
    local boxStroke = Instance.new("UIStroke", box)
    boxStroke.Thickness = 2

    local nameLbl = mkLabel(16, 20)
    local distLbl = mkLabel(14, 18)
    local hpText = mkLabel(14, 18)
    local hpNum = mkLabel(13, 13)
    hpNum.Size = UDim2.new(0, 40, 0, 13)
    hpNum.TextXAlignment = Enum.TextXAlignment.Right

    local hpBg = Instance.new("Frame")
    hpBg.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
    hpBg.BackgroundTransparency = 0.25
    hpBg.BorderSizePixel = 0
    hpBg.Visible = false
    hpBg.ZIndex = 7
    hpBg.Parent = overlay
    local hpBgStroke = Instance.new("UIStroke", hpBg)
    hpBgStroke.Thickness = 1
    hpBgStroke.Color = Color3.new(0, 0, 0)
    local hpFill = Instance.new("Frame")
    hpFill.BorderSizePixel = 0
    hpFill.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
    hpFill.ZIndex = 8
    hpFill.Parent = hpBg

    local headCircle = Instance.new("Frame")
    headCircle.BackgroundTransparency = 1
    headCircle.BorderSizePixel = 0
    headCircle.AnchorPoint = Vector2.new(0.5, 0.5)
    headCircle.Visible = false
    headCircle.ZIndex = 7
    headCircle.Parent = overlay
    Instance.new("UICorner", headCircle).CornerRadius = UDim.new(1, 0)
    local headStroke = Instance.new("UIStroke", headCircle)
    headStroke.Thickness = 2

    local bones = {}
    for i = 1, 25 do bones[i] = mkLine() end 
    local tracer = mkLine()

    local dragOffset = Vector2.new(0, 0)
    local isDragging = false
    local startMousePos = Vector2.new(0, 0)
    local startPosOffset = Vector2.new(0, 0)

    stage.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 then
            isDragging = true
            startMousePos = inp.Position
            startPosOffset = dragOffset
        end
    end)

    stage.InputChanged:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseMovement and isDragging then
            local delta = inp.Position - startMousePos
            dragOffset = startPosOffset + delta
        end
    end)

    stage.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 then
            isDragging = false
        end
    end)

    local smoothHp
    local conn = run.RenderStepped:Connect(function()
        if Unloaded then return end
        
        local pageOn = TabESP.container.Visible
        panel.Visible = pageOn
        if not pageOn then return end

        if not Toggles.VisualActive.Value then
            box.Visible = false
            nameLbl.Visible = false
            distLbl.Visible = false
            hpText.Visible = false
            hpBg.Visible = false
            hpNum.Visible = false
            headCircle.Visible = false
            for _, b in ipairs(bones) do b.Visible = false end
            tracer.Visible = false
            return
        end

        local W, H = overlay.AbsoluteSize.X, overlay.AbsoluteSize.Y
        if W < 10 or H < 10 then return end

        local themeColor = getFactionColor(nil, false)
        local font = getSelectedFont()
        
        local centerX = W * 0.5 + dragOffset.X
        local centerY = H * 0.5 + dragOffset.Y

        local figHeight = math.min(H * 0.7, 200) 
        local figWidth = figHeight * 0.35 
        
        local minX = centerX - figWidth * 0.5
        local maxX = centerX + figWidth * 0.5
        local minY = centerY - figHeight * 0.5
        local maxY = centerY + figHeight * 0.5

        if Toggles.ToggleBox.Value then
            box.Position = UDim2.new(0, minX, 0, minY)
            box.Size = UDim2.new(0, maxX - minX, 0, maxY - minY)
            boxStroke.Color = themeColor
            box.Visible = true
        else
            box.Visible = false
        end

        if Toggles.ToggleName.Value then
            nameLbl.Font = font
            nameLbl.Text = LocalP.Name .. " (You)"
            nameLbl.TextColor3 = themeColor
            nameLbl.Position = UDim2.new(0, centerX - 100, 0, minY - 22)
            nameLbl.Visible = true
        else
            nameLbl.Visible = false
        end

        if Toggles.ToggleDistance.Value then
            distLbl.Font = font
            distLbl.Text = "0m"
            distLbl.Position = UDim2.new(0, centerX - 100, 0, maxY + 3)
            distLbl.Visible = true
        else
            distLbl.Visible = false
        end

        if Toggles.ToggleHealth.Value then
            local char = LocalP.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local maxHp = hum and hum.MaxHealth or 100
            local hp = hum and hum.Health or 100
            local pct = math.clamp(hp / maxHp, 0, 1)
            local hpColor = healthGradient(pct)

            if (HealthStyle.Value or "Bar") == "Text" then
                hpText.Font = font
                hpText.Text = string.format("HP: %d/%d", math.floor(hp), math.floor(maxHp))
                hpText.TextColor3 = hpColor
                local offset = Toggles.ToggleName.Value and 40 or 22
                hpText.Position = UDim2.new(0, centerX - 100, 0, minY - offset)
                hpText.Visible = true
                hpBg.Visible = false
                hpNum.Visible = false
            else
                local barW = 6
                local barH = maxY - minY
                local barX = minX - barW - 6
                
                smoothHp = smoothHp and (smoothHp + (pct - smoothHp) * 0.18) or pct
                local innerH = barH - 2
                local fillH = math.max(0, math.floor(innerH * smoothHp + 0.5))
                
                hpBg.Position = UDim2.new(0, barX, 0, minY)
                hpBg.Size = UDim2.new(0, barW, 0, barH)
                hpFill.Position = UDim2.new(0, 1, 0, 1 + (innerH - fillH))
                hpFill.Size = UDim2.new(1, -2, 0, fillH)
                hpFill.BackgroundColor3 = healthGradient(smoothHp)
                hpBg.Visible = true
                hpText.Visible = false
                
                hpNum.Font = font
                hpNum.Text = tostring(math.floor(hp))
                hpNum.TextColor3 = hpColor
                local numY = math.clamp(minY + 1 + (innerH - fillH) - 6, minY - 2, minY + barH - 10)
                hpNum.Position = UDim2.new(0, barX - 44, 0, numY)
                hpNum.Visible = true
            end
        else
            hpText.Visible = false
            hpBg.Visible = false
            hpNum.Visible = false
            smoothHp = nil
        end

        if Toggles.ToggleSkeleton.Value then
            local skelColor = SkeletonColor.Value or themeColor
            local char = LocalP.Character
            
            -- ПОПЫТКА 1: Твой любимый метод (getSkeletonSegments)
            local segs3d = char and getSkeletonSegments(char) or {}
            
            -- ПОПЫТКА 2: Если метод вернул пусто (R6), рисуем схематичный скелет
            if #segs3d == 0 then
                -- Рисуем статичный скелет относительно центра
                local neckY = centerY - figHeight * 0.25
                local waistY = centerY + figHeight * 0.10
                local shoulderY = neckY + figHeight * 0.05
                
                -- Голова
                local hx, hy = centerX, neckY
                local d = math.max(figWidth * 0.6, 15)
                headCircle.Size = UDim2.new(0, d, 0, d)
                headCircle.Position = UDim2.new(0, hx, 0, hy)
                headStroke.Color = skelColor
                headCircle.Visible = true

                local idx = 1
                -- Торс
                adjustLineParameters(bones[idx], centerX, neckY, centerX, waistY, skelColor); idx=idx+1
                -- Плечи
                local shL_x = centerX - figWidth*0.4
                local shR_x = centerX + figWidth*0.4
                adjustLineParameters(bones[idx], shL_x, shoulderY, shR_x, shoulderY, skelColor); idx=idx+1
                -- Руки
                local elbowLY = shoulderY + figHeight*0.15
                local handLY = elbowLY + figHeight*0.15
                adjustLineParameters(bones[idx], shL_x, shoulderY, shL_x-figWidth*0.1, elbowLY, skelColor); idx=idx+1
                adjustLineParameters(bones[idx], shL_x-figWidth*0.1, elbowLY, shL_x-figWidth*0.2, handLY, skelColor); idx=idx+1
                adjustLineParameters(bones[idx], shR_x, shoulderY, shR_x+figWidth*0.1, elbowLY, skelColor); idx=idx+1
                adjustLineParameters(bones[idx], shR_x+figWidth*0.1, elbowLY, shR_x+figWidth*0.2, handLY, skelColor); idx=idx+1
                -- Ноги
                local kneeL_y = waistY + figHeight*0.25
                local footL_y = kneeL_y + figHeight*0.2
                adjustLineParameters(bones[idx], centerX-figWidth*0.2, waistY, centerX+figWidth*0.2, waistY, skelColor); idx=idx+1
                adjustLineParameters(bones[idx], centerX-figWidth*0.2, waistY, centerX-figWidth*0.25, kneeL_y, skelColor); idx=idx+1
                adjustLineParameters(bones[idx], centerX-figWidth*0.25, kneeL_y, centerX-figWidth*0.3, footL_y, skelColor); idx=idx+1
                adjustLineParameters(bones[idx], centerX+figWidth*0.2, waistY, centerX+figWidth*0.25, kneeL_y, skelColor); idx=idx+1
                adjustLineParameters(bones[idx], centerX+figWidth*0.25, kneeL_y, centerX+figWidth*0.3, footL_y, skelColor); idx=idx+1

                for i = idx, #bones do bones[i].Visible = false end
            else
                -- ЕСЛИ МЕТОД СРАБОТАЛ (R15 или совместимый R6)
                local mnX, mxX, mnY, mxY = math.huge, -math.huge, math.huge, -math.huge
                for _, seg in ipairs(segs3d) do
                    for _, pt in ipairs(seg) do
                        if pt.X < mnX then mnX = pt.X end
                        if pt.X > mxX then mxX = pt.X end
                        if pt.Y < mnY then mnY = pt.Y end
                        if pt.Y > mxY then mxY = pt.Y end
                    end
                end
                
                local pw = math.max(mxX - mnX, 0.1)
                local ph = math.max(mxY - mnY, 0.1)
                local pad = 10
                local scale = math.min((figWidth - pad * 2) / pw, (figHeight - pad * 2) / ph)
                
                local cX = (mnX + mxX) * 0.5
                local cY = (mnY + mxY) * 0.5
                
                local function proj(pt)
                    return centerX + (pt.X - cX) * scale,
                           centerY - (pt.Y - cY) * scale 
                end

                for i = 1, #bones do
                    local seg = segs3d[i]
                    if seg then
                        local x1, y1 = proj(seg[1])
                        local x2, y2 = proj(seg[2])
                        adjustLineParameters(bones[i], x1, y1, x2, y2, skelColor)
                    else
                        bones[i].Visible = false
                    end
                end
                
                local headPart = char:FindFirstChild("Head")
                if headPart then
                    local hx, hy = proj(headPart.Position)
                    local d = math.max(headPart.Size.Y * scale, 10)
                    headCircle.Size = UDim2.new(0, d, 0, d)
                    headCircle.Position = UDim2.new(0, hx, 0, hy)
                    headStroke.Color = skelColor
                    headCircle.Visible = true
                else
                    headCircle.Visible = false
                end
            end
        else
            for _, b in ipairs(bones) do b.Visible = false end
            headCircle.Visible = false
        end

        if Toggles.ToggleTracers.Value then
            local mode = TracerOrigin.Value or "Bottom"
            local oy
            if mode == "Center" then oy = H * 0.5
            elseif mode == "Top" then oy = 0
            else oy = H 
            end
            
            local targetX = centerX
            local targetY = maxY 
            
            local tColor = TracerColor.Value or themeColor
            adjustLineParameters(tracer, W * 0.5, oy, targetX, targetY, tColor)
        else
            tracer.Visible = false
        end
    end)
    addCleanup(function() conn:Disconnect() end)
end
-- ======================================================================
-- PREVIEW BLOCK END
-- ======================================================================

GroupESP:Button("RefreshESP", function()
    local success, err = pcall(function()
        local rd = getgenv().TerminatorRuntimeData
        if rd then
            rd.roleRoot = nil
            rd.myRole = nil
            rd.localRootPart = nil
            rd.sideMap = {}
            rd.mySide = nil
            rd.lastRefresh = tick()
            rd.lastRoleKey = nil
            lastFullDroneScan = 0
            for k in pairs(rd.cachedRoster) do rd.cachedRoster[k] = nil end
            for k in pairs(rd.cachedDrones) do rd.cachedDrones[k] = nil end
            for k in pairs(rd.trackedEntities) do rd.trackedEntities[k] = nil end
            for k in pairs(rd.entityHumanoids) do rd.entityHumanoids[k] = nil end
            for k in pairs(rd.trackedDrones) do rd.trackedDrones[k] = nil end
        end
        CustomRenderer.ClearAll()
        EntityCollector.update()
    end)
    if success then
        win:Notify("Terminator1", "ESP refreshed")
    else
        warn("[Terminator1] Refresh error:", err)
        win:Notify("Terminator1", "Refresh failed")
    end
end)
ForceScan = function()
    task.spawn(function() pcall(EntityCollector.update) end)
end
OnRoleChanged = function()
    CustomRenderer.ClearAll()
end
task.spawn(function()
    while not Unloaded do
        task.wait(30)
        if Unloaded then break end
        pcall(function()
            for k in pairs(droneCandidates) do droneCandidates[k] = nil end
            lastFullDroneScan = 0
            for k in pairs(RuntimeData.cachedDrones) do RuntimeData.cachedDrones[k] = nil end
            for k in pairs(RuntimeData.trackedDrones) do RuntimeData.trackedDrones[k] = nil end
            for rp in pairs(CustomRenderer.droneRegistry) do CustomRenderer.ClearDroneNode(rp) end
            EntityCollector.update()
        end)
    end
end)
LocalP.CharacterAdded:Connect(function()
    task.wait(1)
    ForceScan()
end)
pcall(function()
    LocalP:GetPropertyChangedSignal("Team"):Connect(function()
        task.wait(0.5)
        ForceScan()
    end)
end)
task.spawn(function()
    while not Unloaded do
        local ok, err = pcall(EntityCollector.update)
        if not ok then warn("[Terminator1] scan error:", err) end
        task.wait(0.5)
    end
end)
-- ======================================================================
-- MORTY AIMBOT INTEGRATION START
-- ======================================================================
local Aim = { aiming=false, locked=nil }
local HAS_MOUSEMOVE = type(mousemoverel) == "function"
Conn_mb2down = mouse.Button2Down:Connect(function() Aim.aiming=true end)
Conn_mb2up = mouse.Button2Up:Connect(function() Aim.aiming=false; Aim.locked=nil end)
addCleanup(function() Conn_mb2down:Disconnect(); Conn_mb2up:Disconnect() end)
local function wantsAim()
    local k = AimKeyCode.Value
    local keyName = k.Name
    if keyName == "E" then
        return input:IsKeyDown(k)
    end
    if keyName == "MouseButton1" or keyName == "MouseButton2" then
        return input:IsMouseButtonPressed(Enum.UserInputType[keyName])
    end
    return input:IsKeyDown(k)
end
local function getBest(cam)
    local center = Vector2.new(cam.ViewportSize.X/2, cam.ViewportSize.Y/2)
    local best, bestScore = nil, math.huge
    for rootPart, data in pairs(RuntimeData.trackedEntities) do
        if rootPart and rootPart.Parent then
            local char = data.char
            local skip = false
            if Toggles.AimTeamCheck.Value and data.isAlly then skip = true end
            if not skip then
                local bone = AimBone.Value
                local targetPart = char:FindFirstChild(bone) or char:FindFirstChild("HumanoidRootPart")
                if targetPart then
                    local sp, on = cam:WorldToViewportPoint(targetPart.Position)
                    if on and sp.Z > 0 then
                        local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                        if d <= AimFOV.Value and d < bestScore then
                            bestScore = d
                            best = rootPart
                        end
                    end
                end
            end
        end
    end
    return best
end
local function getAimPos(rootPart)
    local data = RuntimeData.trackedEntities[rootPart]
    if not data then return nil end
    local char = data.char
    local bone = AimBone.Value
    local p = char:FindFirstChild(bone) or char:FindFirstChild("HumanoidRootPart")
    return p and p.Position
end
local FOVCircle = Instance.new("Frame", VisualGuiContainer)
FOVCircle.BackgroundTransparency = 1
FOVCircle.BorderSizePixel = 0
FOVCircle.AnchorPoint = Vector2.new(0.5, 0.5)
FOVCircle.ZIndex = 6
FOVCircle.Visible = false
Instance.new("UICorner", FOVCircle).CornerRadius = UDim.new(1, 0)
local FOVStroke = Instance.new("UIStroke", FOVCircle)
FOVStroke.Thickness = 1.5
local lastAimWarn = 0
Aim.conn = run.RenderStepped:Connect(function()
    local ok, err = pcall(function()
        local cam = WorkspaceService.CurrentCamera
        if not cam then return end
        local enabled = Toggles.AimEnabled.Value
        local insetY = -GuiService:GetGuiInset().Y
        local center = Vector2.new(cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5)
        if enabled and Toggles.AimShowFOV.Value then
            local r = AimFOV.Value
            FOVCircle.Size = UDim2.new(0, r * 2, 0, r * 2)
            FOVCircle.Position = UDim2.new(0, center.X, 0, center.Y + insetY)
            FOVStroke.Color = (Aim.locked and Aim.locked.Parent) and getColor("C_FOVActive") or (AimFOVColor.Value or Color3.new(1, 1, 1))
            FOVCircle.Visible = true
        else
            FOVCircle.Visible = false
        end
        if not enabled then
            Aim.locked = nil
            return
        end
        if not wantsAim() then
            Aim.locked = nil
            return
        end
        if not Aim.locked or not Aim.locked.Parent then
            Aim.locked = getBest(cam)
        end
        if not Aim.locked then return end
        local data = RuntimeData.trackedEntities[Aim.locked]
        if not data then Aim.locked = nil; return end
        local char = data.char
        local hum = RuntimeData.entityHumanoids[Aim.locked]
        if not hum or hum.Health <= 0 then Aim.locked = nil; return end
        local pos = getAimPos(Aim.locked)
        if not pos then return end
        local sp, on = cam:WorldToViewportPoint(pos)
        if not on or sp.Z <= 0 then return end
        local dx = sp.X - center.X
        local dy = sp.Y - center.Y
        if math.abs(dx) < 0.5 and math.abs(dy) < 0.5 then return end
        local sm = AimSmooth.Value
        if HAS_MOUSEMOVE then
            local mx, my
            if sm <= 1 then
                mx, my = dx, dy
            else
                mx, my = dx/sm, dy/sm
            end
            mx = mx + (math.random() - 0.5) * 0.6
            my = my + (math.random() - 0.5) * 0.6
            pcall(mousemoverel, mx, my)
        else
            local goal = CFrame.lookAt(cam.CFrame.Position, pos)
            cam.CFrame = cam.CFrame:Lerp(goal, 1 / sm)
        end
    end)
    if not ok and tick() - lastAimWarn > 3 then
        lastAimWarn = tick()
        warn("aim error:", err)
    end
end)
function getColor(key)
    if key == "C_FOVActive" then return AimFOVColor.Value or Color3.fromRGB(247,224,92) end
    return Color3.new(1,1,1)
end
addCleanup(function()
    if Aim.conn then Aim.conn:Disconnect() end
    FOVCircle:Destroy()
end)
-- ======================================================================
-- MORTY AIMBOT INTEGRATION END
-- ======================================================================
local renderConn = run.RenderStepped:Connect(function()
    local activeCamera = WorkspaceService.CurrentCamera
    if not activeCamera then return end
    if Options.CustomFOV then
        activeCamera.FieldOfView = Options.CustomFOV.Value
    end
    local masterESP = Toggles.VisualActive.Value
    local dronesESP = Toggles.ToggleDrones.Value
    local checkTeam = Toggles.VisualTeamCheck.Value
    for rPart in pairs(CustomRenderer.registry) do
        if not RuntimeData.trackedEntities[rPart] then CustomRenderer.ClearNode(rPart) end
    end
    for rPart in pairs(CustomRenderer.droneRegistry) do
        if not RuntimeData.trackedDrones[rPart] then CustomRenderer.ClearDroneNode(rPart) end
    end
    local localPositionRef = RuntimeData.localRootPart
    local guiInsetOffset = -GuiService:GetGuiInset().Y
    local maxDist = MaxDistance.Value or 4000
    local maxDroneDist = RuntimeData.maxDroneDistance
    if masterESP then
        for rootPart, entityData in pairs(RuntimeData.trackedEntities) do
            local character = entityData.char
            local isAlly = entityData.isAlly
            if rootPart.Parent and character.Parent then
                local humanoidObj = RuntimeData.entityHumanoids[rootPart]
                if humanoidObj and humanoidObj.Health > 0 then
                    if checkTeam and isAlly then
                        local n = CustomRenderer.registry[rootPart]
                        if n then CustomRenderer.HideAll(n) end
                        continue
                    end
                    local dist = localPositionRef
                        and (rootPart.Position - localPositionRef.Position).Magnitude
                        or 0
                    if dist <= maxDist then
                        if not CustomRenderer.registry[rootPart] then
                            CustomRenderer.Allocate(rootPart)
                        end
                        CustomRenderer.RenderEntity(
                            CustomRenderer.registry[rootPart], rootPart, character, activeCamera,
                            guiInsetOffset, dist, humanoidObj, entityData
                        )
                    else
                        local n = CustomRenderer.registry[rootPart]
                        if n then CustomRenderer.HideAll(n) end
                    end
                else
                    local n = CustomRenderer.registry[rootPart]
                    if n then CustomRenderer.HideAll(n) end
                end
            end
        end
    else
        for _, n in pairs(CustomRenderer.registry) do CustomRenderer.HideAll(n) end
    end
    if dronesESP then
        local droneTeamCheck = Toggles.DroneTeamCheck.Value
        for rootPart, droneInfo in pairs(RuntimeData.trackedDrones) do
            if rootPart and rootPart.Parent and droneInfo and droneInfo.model.Parent then
                local isAlly = droneInfo.isMyTeam == true
                if droneTeamCheck and isAlly then
                    local n = CustomRenderer.droneRegistry[rootPart]
                    if n then CustomRenderer.HideAll(n) end
                else
                    local dist = localPositionRef
                        and (rootPart.Position - localPositionRef.Position).Magnitude
                        or 0
                    if dist <= maxDroneDist then
                        if not CustomRenderer.droneRegistry[rootPart] then
                            CustomRenderer.AllocateDrone(rootPart)
                        end
                        local dNode = CustomRenderer.droneRegistry[rootPart]
                        CustomRenderer.RenderDrone(dNode, rootPart, droneInfo, activeCamera, guiInsetOffset, dist)
                    else
                        local n = CustomRenderer.droneRegistry[rootPart]
                        if n then CustomRenderer.HideAll(n) end
                    end
                end
            end
        end
    else
        for _, n in pairs(CustomRenderer.droneRegistry) do CustomRenderer.HideAll(n) end
    end
end)
addCleanup(function() renderConn:Disconnect() end)
-- Silent Aim
do
    local Players = game:GetService("Players")
    local WS = game:GetService("Workspace")
    local LP = Players.LocalPlayer
    local RS = game:GetService("RunService")
    local silentTargetPos = nil
    local silentActive = false
    local SilentFOVCircle = Instance.new("Frame", VisualGuiContainer)
    SilentFOVCircle.BackgroundTransparency = 1
    SilentFOVCircle.BorderSizePixel = 0
    SilentFOVCircle.AnchorPoint = Vector2.new(0.5, 0.5)
    SilentFOVCircle.ZIndex = 7
    SilentFOVCircle.Visible = false
    Instance.new("UICorner", SilentFOVCircle).CornerRadius = UDim.new(1, 0)
    local SilentFOVStroke = Instance.new("UIStroke", SilentFOVCircle)
    SilentFOVStroke.Thickness = 1.5
    addCleanup(function() SilentFOVCircle:Destroy() end)
    local function isTeammate(plr)
        if not Toggles.SilentTeamCheck.Value then return false end
        if plr.Team and LP.Team and plr.Team == LP.Team then return true end
        local myChar = LP.Character
        if not myChar or not plr.Character then return false end
        if myChar.Parent and plr.Character.Parent and myChar.Parent == plr.Character.Parent then
            return true
        end
        if RuntimeData.mySide and plr.Character.Parent and RuntimeData.sideMap[plr.Character.Parent] then
            if RuntimeData.sideMap[plr.Character.Parent] == RuntimeData.mySide then return true end
        end
        return false
    end
    local function getSilentTarget()
        local cam = WS.CurrentCamera
        if not cam then return nil end
        local vp = cam.ViewportSize
        local center = Vector2.new(vp.X / 2, vp.Y / 2)
        local fov = SilentFOV.Value
        local maxDist = SilentMaxDistance.Value
        local localRoot = RuntimeData.localRootPart
        local best, bestDist = nil, math.huge
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP and plr.Character then
                local hum = plr.Character:FindFirstChildOfClass("Humanoid")
                if hum and hum.Health > 0 and not isTeammate(plr) then
                    local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        if localRoot then
                            local d3 = (hrp.Position - localRoot.Position).Magnitude
                            if d3 > maxDist then continue end
                        end
                        local sp, onScreen = cam:WorldToViewportPoint(hrp.Position)
                        if onScreen and sp.Z > 0 then
                            local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                            if d <= fov and d < bestDist then
                                bestDist = d
                                best = hrp.Position + Vector3.new(0, 0.5, 0)
                            end
                        end
                    end
                end
            end
        end
        return best
    end
    local getTargetConn = RS.Heartbeat:Connect(function()
        if Toggles.SilentEnabled.Value then
            silentActive = true
            silentTargetPos = getSilentTarget()
        else
            silentActive = false
            silentTargetPos = nil
        end
    end)
    addCleanup(function() getTargetConn:Disconnect() end)
    local main
    main = hookmetamethod(game, "__newindex", newcclosure(function(self, key, value)
        if silentActive and silentTargetPos then
            if typeof(self) == "Instance" and self:IsA("BasePart") and
                key == "CFrame" and typeof(value) == "CFrame" then
                local cam = WS.CurrentCamera
                if cam and self:IsDescendantOf(cam) then
                    return main(self, key, value)
                end
                return main(self, key, CFrame.new(value.Position, silentTargetPos))
            end
        end
        return main(self, key, value)
    end))
    local silentRenderConn = RS.RenderStepped:Connect(function()
        local cam = WS.CurrentCamera
        if not cam then return end
        local enabled = Toggles.SilentEnabled.Value
        local show = Toggles.SilentShowFOV.Value
        local insetY = -GuiService:GetGuiInset().Y
        local vp = cam.ViewportSize
        local center = Vector2.new(vp.X / 2, vp.Y / 2)
        if enabled and show then
            local r = SilentFOV.Value
            SilentFOVCircle.Size = UDim2.new(0, r * 2, 0, r * 2)
            SilentFOVCircle.Position = UDim2.new(0, center.X, 0, center.Y + insetY)
            SilentFOVStroke.Color = SilentFOVColor.Value or Color3.new(1, 1, 1)
            SilentFOVCircle.Visible = true
        else
            SilentFOVCircle.Visible = false
        end
    end)
    addCleanup(function() silentRenderConn:Disconnect() end)
end
local drawSkeletons = {}
local function getOrCreateDrawLines(plr, count)
    if not drawSkeletons[plr] then drawSkeletons[plr] = {} end
    local pool = drawSkeletons[plr]
    for i = #pool + 1, count do
        local l = Drawing.new("Line")
        l.Visible = false
        l.Thickness = 1.5
        pool[i] = l
    end
    return pool
end
-- ======================================================================
-- FIXED SKELETON DRAWING (CHECKS VISUALACTIVE)
-- ======================================================================
local drawSkelConn = run.RenderStepped:Connect(function()
    if Unloaded then return end
    
    -- ИСПРАВЛЕНИЕ: Проверяем и Главный переключатель (Enable), и Скелет (Skeleton)
    if not Toggles.VisualActive.Value or not Toggles.ToggleSkeleton.Value then
        for _, pool in pairs(drawSkeletons) do
            for _, l in ipairs(pool) do l.Visible = false end
        end
        return
    end
    
    local cam = WorkspaceService.CurrentCamera
    if not cam then return end
    
    for rootPart, data in pairs(RuntimeData.trackedEntities) do
        local char = data.char
        local plr = PlayerService:GetPlayerFromCharacter(char)
        if not (char and char.Parent and plr) then continue end
        
        if Toggles.VisualTeamCheck.Value and data.isAlly then
             local pool = drawSkeletons[plr]
             if pool then for _, l in ipairs(pool) do l.Visible = false end end
             continue 
        end

        local hum = RuntimeData.entityHumanoids[rootPart]
        if not (hum and hum.Health > 0) then continue end
        
        local segs = getSkeletonSegments(char)
        local pool = getOrCreateDrawLines(plr, #segs)
        
        for i, seg in ipairs(segs) do
            local sA, onA = cam:WorldToViewportPoint(seg[1])
            local sB, onB = cam:WorldToViewportPoint(seg[2])
            local l = pool[i]
            l.Color = SkeletonColor.Value or data.color or Color3.new(1,1,1)
            if onA and onB and sA.Z > 0 and sB.Z > 0 then
                l.From = Vector2.new(sA.X, sA.Y)
                l.To   = Vector2.new(sB.X, sB.Y)
                l.Visible = true
            else
                l.Visible = false
            end
        end
        for i = #segs + 1, #pool do pool[i].Visible = false end
    end
    
    for plr, pool in pairs(drawSkeletons) do
        if not plr.Parent then
            for _, l in ipairs(pool) do l:Remove() end
            drawSkeletons[plr] = nil
        end
    end
end)
-- ======================================================================
addCleanup(function()
    drawSkelConn:Disconnect()
    for _, pool in pairs(drawSkeletons) do
        for _, l in ipairs(pool) do l:Remove() end
    end
end)
local fpsLabel = win.container.Main.Pages.Pages_Container.Parent.FpsLabel
local frames, lastUpdate = 0, tick()
local fpsConn = run.RenderStepped:Connect(function()
    frames = frames + 1
    if tick() - lastUpdate >= 1 then
        fpsLabel.Text = "FPS: " .. frames
        frames = 0
        lastUpdate = tick()
    end
end)
addCleanup(function() fpsConn:Disconnect() end)
return win
