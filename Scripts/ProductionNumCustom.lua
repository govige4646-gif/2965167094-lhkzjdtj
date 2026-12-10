local tbProductionNumCustom = GameMain:NewMod("ProductionNumCustom");

xlua.private_accessible(CS.Panel_BuildingProduceList)

local leaveList = {}
local produceList

local function SetNum(num)
    produceList.Building.ProduceMachine:LoopTask(produceList.OnLoopTaskIndex, num);
end

function tbProductionNumCustom:inputProductionNum(_)
    local machine = produceList.Building.ProduceMachine
    if (produceList.Building == null or machine == null) then
        return ;
    end
    local tbWindow = GameMain:GetMod("SimpleWindow"):GetWindow("ProductionNumWindow");
    tbWindow:SetCallback(SetNum)
    tbWindow:Show()
end

function tbProductionNumCustom:GetProductWindow(_, _, Obj)
    local window = Obj[0];
    local show = (Obj[1] == 1) or false
    if (show and window:ToString() == "Wnd_BuildingProduce") then
        produceList = window.ProduceList
        if (produceList.LoopMenu._list:GetChild("输入循环次数") == nil) then
            local button = produceList.LoopMenu:AddItem("输入循环次数", CS.FairyGUI.EventCallback1(self.inputProductionNum))
            leaveList[#leaveList + 1] = button
        end
    end
end

function tbProductionNumCustom:OnInit()
    GameMain:GetMod("_Event"):RegisterEvent(g_emEvent.WindowEvent, function(e, Thing, Obj)
        GameMain:GetMod("ProductionNumCustom"):GetProductWindow(e, Thing, Obj)
    end, "ProductionNumCustom");
end

function tbProductionNumCustom:OnLeave()
    for i = 1, #leaveList do
        if leaveList[i] ~= nil then
            leaveList[i].data = nil
        end
    end
    leaveList = {}
end
