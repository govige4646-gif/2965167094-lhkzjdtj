-- 夺灵术
local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("Magic_DLS");


function tbMagic:Init()
end

function tbMagic:TargetCheck(k, t)
	local tLuaHelper = t.LuaHelper
	return true;
end

function tbMagic:MagicEnter(IDs, IsThing)
	self.TargetID = IDs[0];
end

function tbMagic:MagicStep(dt, duration)--返回值  0继续 1成功并结束 -1失败并结束
	self:SetProgress(duration/self.magic.Param1);
	if duration >= self.magic.Param1 then	
		return 1;	
	end
	return 0;
end

function tbMagic:MagicLeave(success)	
	if success == true then
		local target = ThingMgr:FindThingByID(self.TargetID)
		local npc = self.bind
		local N1 = target:GetProperty("NpcLingMaxValue");
		local N2 = target:GetProperty("MaxAge");
		self.bind.PropertyMgr:ModifierProperty("NpcLingMaxValue",N1*0.5,0,0,0);
		npc.LuaHelper:AddPracticeResource("Ling",N1*0.5);
		self.bind.PropertyMgr:ModifierProperty("MaxAge",N2*0.5,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcLingMaxValue",-N1,0,0,0);
		target.LuaHelper:AddPracticeResource("Ling",-N1);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("MaxAge",-N2,0,0,0);
	end	
end

function tbMagic:OnGetSaveData()
	return nil;	
end

function tbMagic:OnLoadData(tbData,IDs, IsThing)	
	self.TargetID = IDs[0]
end
