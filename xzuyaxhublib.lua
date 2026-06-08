local XZuyaXLibrary = {}
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

-- Tema Warna UI
local Theme = {
    Background = Color3.fromRGB(15, 10, 25),
    Container = Color3.fromRGB(25, 15, 40),
    NeonStroke = Color3.fromRGB(170, 0, 255),
    Accent = Color3.fromRGB(220, 50, 255),
    Text = Color3.fromRGB(255, 255, 255),
    DimText = Color3.fromRGB(180, 180, 180)
}

function XZuyaXLibrary:CreateWindow(options)
    local WindowName = options.Title or "XZuyaX's UI Library"
    local FolderName = options.Folder or "XZuyaXHub"
    
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "XZuyaXUI"
    ScreenGui.Parent = CoreGui
    ScreenGui.ResetOnSpawn = false

    -- Main Frame
    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.Size = options.Size or UDim2.fromOffset(600, 450)
    MainFrame.Position = UDim2.fromScale(0.5, 0.5)
    MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    MainFrame.BackgroundColor3 = Theme.Background
    MainFrame.Parent = ScreenGui

    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 10)
    UICorner.Parent = MainFrame

    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Theme.NeonStroke
    UIStroke.Thickness = 2
    UIStroke.Parent = MainFrame

    -- Title Bar
    local TitleBar = Instance.new("Frame")
    TitleBar.Size = UDim2.new(1, 0, 0, 40)
    TitleBar.BackgroundTransparency = 1
    TitleBar.Parent = MainFrame

    local TitleText = Instance.new("TextLabel")
    TitleText.Text = WindowName
    TitleText.Font = Enum.Font.GothamBold
    TitleText.TextColor3 = Theme.Text
    TitleText.TextSize = 18
    TitleText.Position = UDim2.new(0, 40, 0, 0)
    TitleText.Size = UDim2.new(1, -40, 1, 0)
    TitleText.TextXAlignment = Enum.TextXAlignment.Left
    TitleText.BackgroundTransparency = 1
    TitleText.Parent = TitleBar

    -- Tab Container (Kiri)
    local TabContainer = Instance.new("ScrollingFrame")
    TabContainer.Size = UDim2.new(0, options.SideBarWidth or 150, 1, -50)
    TabContainer.Position = UDim2.new(0, 10, 0, 40)
    TabContainer.BackgroundTransparency = 1
    TabContainer.ScrollBarThickness = 0
    TabContainer.Parent = MainFrame

    local TabListLayout = Instance.new("UIListLayout")
    TabListLayout.Padding = UDim.new(0, 5)
    TabListLayout.Parent = TabContainer

    -- Content Container (Kanan)
    local ContentContainer = Instance.new("Frame")
    ContentContainer.Size = UDim2.new(1, -(options.SideBarWidth or 150) - 30, 1, -50)
    ContentContainer.Position = UDim2.new(0, (options.SideBarWidth or 150) + 20, 0, 40)
    ContentContainer.BackgroundColor3 = Theme.Container
    ContentContainer.Parent = MainFrame
    
    Instance.new("UICorner", ContentContainer).CornerRadius = UDim.new(0, 8)
    local ContentStroke = Instance.new("UIStroke", ContentContainer)
    ContentStroke.Color = Theme.NeonStroke
    ContentStroke.Thickness = 1
    ContentStroke.Transparency = 0.5

    local Window = {}
    local CurrentTab = nil

    function Window:Tab(tabOptions)
        local TabButton = Instance.new("TextButton")
        TabButton.Size = UDim2.new(1, 0, 0, 35)
        TabButton.BackgroundColor3 = Theme.Container
        TabButton.Text = "  " .. tabOptions.Title
        TabButton.Font = Enum.Font.GothamSemibold
        TabButton.TextColor3 = Theme.DimText
        TabButton.TextSize = 14
        TabButton.TextXAlignment = Enum.TextXAlignment.Left
        TabButton.Parent = TabContainer
        
        Instance.new("UICorner", TabButton).CornerRadius = UDim.new(0, 6)
        local TabStroke = Instance.new("UIStroke", TabButton)
        TabStroke.Color = Theme.NeonStroke
        TabStroke.Transparency = 1

        local TabContent = Instance.new("ScrollingFrame")
        TabContent.Size = UDim2.new(1, -20, 1, -20)
        TabContent.Position = UDim2.new(0, 10, 0, 10)
        TabContent.BackgroundTransparency = 1
        TabContent.Visible = false
        TabContent.ScrollBarThickness = 2
        TabContent.Parent = ContentContainer

        local ContentLayout = Instance.new("UIListLayout")
        ContentLayout.Padding = UDim.new(0, 8)
        ContentLayout.Parent = TabContent

        TabButton.MouseButton1Click:Connect(function()
            if CurrentTab then CurrentTab.Visible = false end
            CurrentTab = TabContent
            TabContent.Visible = true
            
            -- Efek nyala pas diklik
            TweenService:Create(TabButton, TweenInfo.new(0.3), {TextColor3 = Theme.Text}):Play()
            TweenService:Create(TabStroke, TweenInfo.new(0.3), {Transparency = 0}):Play()
        end)

        local Tab = {}

        -- Komponen Tombol
        function Tab:Button(btnOptions)
            local ButtonFrame = Instance.new("TextButton")
            ButtonFrame.Size = UDim2.new(1, 0, 0, 40)
            ButtonFrame.BackgroundColor3 = Theme.Background
            ButtonFrame.Text = btnOptions.Title
            ButtonFrame.Font = Enum.Font.GothamBold
            ButtonFrame.TextColor3 = Theme.Text
            ButtonFrame.TextSize = 14
            ButtonFrame.Parent = TabContent
            
            Instance.new("UICorner", ButtonFrame).CornerRadius = UDim.new(0, 6)
            local BtnStroke = Instance.new("UIStroke", ButtonFrame)
            BtnStroke.Color = Theme.Accent
            BtnStroke.Thickness = 1

            ButtonFrame.MouseButton1Click:Connect(function()
                if btnOptions.Callback then
                    btnOptions.Callback()
                end
            end)
        end

        -- Komponen Toggle
        function Tab:Toggle(tglOptions)
            local ToggleFrame = Instance.new("Frame")
            ToggleFrame.Size = UDim2.new(1, 0, 0, 40)
            ToggleFrame.BackgroundColor3 = Theme.Background
            ToggleFrame.Parent = TabContent
            
            Instance.new("UICorner", ToggleFrame).CornerRadius = UDim.new(0, 6)

            local ToggleLabel = Instance.new("TextLabel")
            ToggleLabel.Text = "  " .. tglOptions.Title
            ToggleLabel.Font = Enum.Font.Gotham
            ToggleLabel.TextColor3 = Theme.Text
            ToggleLabel.TextSize = 14
            ToggleLabel.Size = UDim2.new(1, -60, 1, 0)
            ToggleLabel.TextXAlignment = Enum.TextXAlignment.Left
            ToggleLabel.BackgroundTransparency = 1
            ToggleLabel.Parent = ToggleFrame

            local ToggleBtn = Instance.new("TextButton")
            ToggleBtn.Size = UDim2.new(0, 40, 0, 20)
            ToggleBtn.Position = UDim2.new(1, -50, 0.5, -10)
            ToggleBtn.BackgroundColor3 = Theme.Container
            ToggleBtn.Text = ""
            ToggleBtn.Parent = ToggleFrame
            Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(1, 0)
            
            local ToggleCircle = Instance.new("Frame")
            ToggleCircle.Size = UDim2.new(0, 16, 0, 16)
            ToggleCircle.Position = UDim2.new(0, 2, 0.5, -8)
            ToggleCircle.BackgroundColor3 = Theme.DimText
            ToggleCircle.Parent = ToggleBtn
            Instance.new("UICorner", ToggleCircle).CornerRadius = UDim.new(1, 0)

            local Toggled = tglOptions.Default or false

            local function UpdateToggle()
                if Toggled then
                    TweenService:Create(ToggleCircle, TweenInfo.new(0.2), {Position = UDim2.new(1, -18, 0.5, -8), BackgroundColor3 = Theme.Accent}):Play()
                else
                    TweenService:Create(ToggleCircle, TweenInfo.new(0.2), {Position = UDim2.new(0, 2, 0.5, -8), BackgroundColor3 = Theme.DimText}):Play()
                end
                if tglOptions.Callback then tglOptions.Callback(Toggled) end
            end

            UpdateToggle()

            ToggleBtn.MouseButton1Click:Connect(function()
                Toggled = not Toggled
                UpdateToggle()
            end)
        end

        return Tab
    end

    return Window
end

return XZuyaXLibrary
