--脊柱摘除
local tbTable = GameMain:GetMod("MagicHelper")--获取神通模块 这里不要动
local jdMagic = tbTable:GetMagic("Jizhu_Magic")--创建一个新的神通class

--注意-
--神通脚本运行的时候有两个固定变量
--self.bind 执行神通的npcObj
--self.magic 当前神通的数据，也就是定义在xml里的数据

function jdMagic:Init()
end

--神通是否可用
function jdMagic:EnableCheck(npc)
	return true
end


--目标合法检测 首先会通过magic的SelectTarget过滤，然后再通过这里过滤
--IDs是一个List<int> 如果目标是非对象，里面的值就是地点key，如果目标是物体，值就是对象ID，否则为nil
--IsThing 目标类型是否为物体
function jdMagic:TargetCheck(key, t)	
	local npc = t
	tLuaHelper = t.LuaHelper
	local part = npc.PropertyMgr.BodyData:GetPart("Spine");
	if (npc.PropertyMgr.BodyData:PartIsBroken("Spine")) then
		self:SetCheckMsg(XT("该角色没有"))
		return false
	end
	if (t.Camp == g_emFightCamp.Player) then
		return true
	end
	return true;
end

--开始施展神通
function jdMagic:MagicEnter(IDs, IsThing)
	self.targetId = IDs[0]--获取目标信息
  local target = ThingMgr:FindThingByID(self.targetID)
  if target then
    target.Lock:Lock(self.bind)
  end
end

--神通施展过程中，需要返回值
-- 成功率跟
--返回值  0继续 1成功并结束 -1失败并结束
function jdMagic:MagicStep(dt, duration)
	self:SetProgress(duration/self.magic.Param1)--设置施展进度 主要用于UI显示 这里使用了参数1作为施法时间
	if duration >= self.magic.Param1  then
		return 1
	end
	return 0
end

--施展完成/失败 success是否成功
function jdMagic:MagicLeave(success)
  local target = ThingMgr:FindThingByID(self.targetId)
  if target then
    target.Lock:UnLock(self.bind)
  end
  if target then
    -- 成功的事件。
    if success then
		target:AddDamage( "Spine", "CutOff", 1.0);
    end
  end
end

--存档 如果没有返回空 有就返回Table(KV)
function jdMagic:OnGetSaveData()
	
end

--读档 tbData是存档数据 IDs和IsThing同进入
function jdMagic:OnLoadData(tbData,IDs, IsThing)	
	self.targetId = IDs[0]--获取目标信息
end
