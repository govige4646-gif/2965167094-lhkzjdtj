local QuickLing = GameMain:GetMod("QuickLing");
local flag = 0;
local index =10;
local count = 0;

function QuickLing:OnInit()
    print("全图快速灵土初始化调用");
    count = GridMgr.GridCount - 1;
end

function QuickLing:OnStep(dt)
    if flag == 0 then
        if (Map.Terrain:GetTerrain(index).DisplayName == "浅水" or Map.Terrain:GetTerrain(index).DisplayName ==
            "深水") then
            Map.Terrain:FullTerrain(index, "LingWater");
            index = index + 1;
        elseif (Map.Terrain:GetTerrain(index).DisplayName == "灵水") then
            index = index + 1;
        else
            Map.Terrain:FullTerrain(index, "LingSoil");
            index = index + 1;
        end
        if index == count then
            flag = 1;
            index = 0;
        end
    else
    end
end

function QuickLing:OnSave()
	-- print(flag);
    local tbSave = {indexData=index, flagData=flag};
    print("存档数据");
	print(tbSave.indexData);
    return tbSave;
end

function QuickLing:OnLoad(tbLoad)
	print("全图快速灵土读档调用")
	if tbLoad ~= nil then
        index = tbLoad.indexData;
        flag = tbLoad.flagData;
        print(index);
        print(flag);
    end
end
