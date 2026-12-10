local SimpleWindow = GameMain:GetMod("SimpleWindow");--先注册一个新的MOD模块
local tbWindow = SimpleWindow:CreateWindow("ProductionNumWindow");

local callback
function tbWindow:SetCallback(call)
    callback = call
end

function tbWindow:OnInit()
    self:SetTitle("生产数量")
    self:SetSize(260, 200)
    local input = UIPackage.CreateObject("InGame", "InputTextArea");
    local textField = input.m_title.inputTextField
    textField.restrict = "\\d"
    textField.maxLength = 7
    textField.textField.singleLine = true
    input.viewHeight = 30.0
    input.viewWidth = 100.0
    self.input = input
    self.window:AddObj(self.input, 40, 70)
    self:AddButton("ok", "确认", 150, 70);
    --CS.GRoot:AddChild(self)
    --self.window:Center()
end

function tbWindow:OnShow()
end

function tbWindow:OnHide()
    self.input.m_title.inputTextField.text = ""
end

-- 事件类型 "onClick","onKeyDown","onClickLink","onRightClick","onClickLink"
function tbWindow:OnObjectEvent(t, obj, context)
    if t == "onClick" then
        if (obj.name == "ok") then
            local text = self.input.m_title.inputTextField.text
            local tempNum = tonumber(text)
            local num
            if (tempNum ~= nil) then
                num = tempNum
            else
                num = 0
            end
            if (callback ~= nil) then
                callback(num)
            end
            self:Hide()
        end
    end
end