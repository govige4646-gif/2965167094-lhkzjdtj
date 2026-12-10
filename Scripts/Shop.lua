--[[local WUPINDAIMA = GameMain:GetMod("WUPINDAIMA");

--必须在OnBeforeInit中执行，这个时候系统只初始化了ThingDef。但是还没初始化所有物品的实体。StorageRing要改成你自己的名称
function WUPINDAIMA:OnBeforeInit()
	local CostItems = {};
	local newitem = CS.XiaWorld.ItemCostData() 
	newitem.name = "Item_LingStone";
	newitem.count = 1;

	local zaohuayulu = ThingMgr:GetDef(CS.XiaWorld.g_emThingType.Item, "Item_ZaoHuaYuLu") 
	local wupin = {zaohuayulu}
	for k,v in pairs(wupin) do
		if not v.Item then
			v.Item = CS.XiaWorld.ItemData();
		end
		if not v.Item.BeMade then
			v.Item.BeMade = CS.XiaWorld.ItemBeMadeData();
		end
		v.Item.BeMade.CostItems:Add(newitem)
	end
end
]]--

local JYS = GameMain:GetMod("JYS");

local function AddCostItem(ItemName,CostItemName,CostItemCount)
	local ThingDef = CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Item, ItemName);
	if not ThingDef then
		print("不存在的物品：" .. ItemName)
	end
	if not CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Item, CostItemName) then
		print("不存在的需求物品：" .. CostItemName)
	end
	--修复重新加载存档导致的重复修改的bug。
	if ThingDef.Item and ThingDef.Item.BeMade and ThingDef.Item.BeMade.CostItems then
		for k,v in pairs(ThingDef.Item.BeMade.CostItems) do
			if v.name == CostItemName then
				return;
			end
		end
	end

	local newitem = CS.XiaWorld.ItemCostData()
	newitem.name = CostItemName;
	newitem.minlevel = 1;
	newitem.maxlevel = 9999;
	newitem.count = CostItemCount;

	if not ThingDef.Item then
		ThingDef.Item = CS.XiaWorld.ItemData();
	end
	--手动处理DrugBase子类别的BUG。检测 如果DrugBase的子类别的BeMade是一致的，重新创建一个空白的。
	if ThingDef.Parent == "DrugBase" then
		local ParentDef = CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Item, "DrugBase");
		if ThingDef.Item.BeMade == ParentDef.Item.BeMade then
			ThingDef.Item.BeMade = CS.XiaWorld.ThingBeMadeData();
			ThingDef.Item.BeMade.WorkToMake = 100;
			ThingDef.Item.BeMade.CostStuffCount = 0;
		end
	end
	
	if not ThingDef.Item.BeMade then
		ThingDef.Item.BeMade = CS.XiaWorld.ThingBeMadeData();
	end
	if not ThingDef.Item.BeMade.CostItems then
		ThingDef.Item.BeMade.CostItems = CS.System.Collections.Generic["List`1[XiaWorld.ItemCostData]"]()
	end
	ThingDef.Item.BeMade.CostItems:Add(newitem)
end

function JYS:OnBeforeInit()
	AddCostItem("Item_LingCrystal","Item_LingStone", 1);
	AddCostItem("Item_BossFeng_HuoYu","Item_LingStone", 1);
	AddCostItem("Item_BossFeng_GangYu","Item_LingStone", 1);
	AddCostItem("Item_BossFeng_TouYu","Item_LingStone", 1);
	AddCostItem("Item_BossFeng_WeiYu","Item_LingStone", 1);
	AddCostItem("Item_BossFeng_Gu","Item_LingStone", 1);
	AddCostItem("Item_BossFeng_HongYu","Item_LingStone", 1);
	AddCostItem("Item_BossFeng_Meat","Item_LingStone", 1);
	AddCostItem("Item_DragonScale","Item_LingStone", 1);
	AddCostItem("Item_BossLong_Jiao","Item_LingStone", 1);
	AddCostItem("Item_BossLong_Zhua","Item_LingStone", 1);
	AddCostItem("Item_BossLong_Lin","Item_LingStone", 1);
	AddCostItem("Item_BossLong_NiLin","Item_LingStone", 1);
	AddCostItem("Item_BossLong_Jing","Item_LingStone", 1);
	AddCostItem("Item_BossLong_Meat","Item_LingStone", 1);
	AddCostItem("Item_BossZhuLong_BaiLin","Item_LingStone", 1);
	AddCostItem("Item_BossZhuLong_HeiLin","Item_LingStone", 1);
	AddCostItem("Item_BossZhuLong_Eye","Item_LingStone", 1);
	AddCostItem("Item_BossZhuLong_TianLin","Item_LingStone", 1);
	AddCostItem("Item_BossZhuLong_LongYu","Item_LingStone", 1);
	AddCostItem("Item_BossZhuLong_Meat","Item_LingStone", 1);
	AddCostItem("Item_JinEssence","Item_LingStone", 1);
	AddCostItem("Item_MuEssence","Item_LingStone", 1);
	AddCostItem("Item_ShuiEssence","Item_LingStone", 1);
	AddCostItem("Item_HuoEssence","Item_LingStone", 1);
	AddCostItem("Item_TuEssence","Item_LingStone", 1);
	AddCostItem("Item_ThunderAir","Item_LingStone", 1);
	AddCostItem("Item_XianBone","Item_LingStone", 1);
	AddCostItem("Item_XianBoneBall","Item_LingStone", 1);
	AddCostItem("Item_ZaoHuaYuZi","Item_LingStone", 1);
	AddCostItem("Item_BenYuan_None","Item_LingStone", 1);
	AddCostItem("Item_BenYuan_Jin","Item_LingStone", 1);
	AddCostItem("Item_BenYuan_Mu","Item_LingStone", 1);
	AddCostItem("Item_BenYuan_Shui","Item_LingStone", 1);
	AddCostItem("Item_BenYuan_Huo","Item_LingStone", 1);
	AddCostItem("Item_BenYuan_Tu","Item_LingStone", 1);

	AddCostItem("Item_SP_Clothes1","Item_LingStone", 1);
	AddCostItem("Item_SP_Clothes2","Item_LingStone", 1);
	AddCostItem("Item_SP_Clothes3","Item_LingStone", 1);
	AddCostItem("Item_SP_Clothes4","Item_LingStone", 1);
	AddCostItem("Item_SP_Clothes5","Item_LingStone", 1);
	AddCostItem("Item_SP_Clothes6","Item_LingStone", 1);
	AddCostItem("Item_SP_Clothes7","Item_LingStone", 1);
	AddCostItem("Item_SP_Clothes8","Item_LingStone", 1);
	AddCostItem("Item_SP_Clothes9","Item_LingStone", 1);
	AddCostItem("Item_SP_Clothes10","Item_LingStone", 1);
	AddCostItem("Item_SP_Trousers1","Item_LingStone", 1);
	AddCostItem("Item_SP_Trousers2","Item_LingStone", 1);
	AddCostItem("Item_SP_Trousers3","Item_LingStone", 1);
	AddCostItem("Item_SP_Trousers4","Item_LingStone", 1);
	AddCostItem("Item_SP_Trousers5","Item_LingStone", 1);
	AddCostItem("Item_SP_Trousers6","Item_LingStone", 1);
	AddCostItem("Item_SP_Trousers7","Item_LingStone", 1);
	AddCostItem("Item_SP_Trousers8","Item_LingStone", 1);
	AddCostItem("Item_SP_Trousers9","Item_LingStone", 1);
	AddCostItem("Item_SP_Trousers10","Item_LingStone", 1);
	
	AddCostItem("FengShuiItem_YinZhang1","Item_LingStone", 1);
	AddCostItem("FengShuiItem_YinZhang2","Item_LingStone", 1);
	AddCostItem("FengShuiItem_YinZhang3","Item_LingStone", 1);
	AddCostItem("FengShuiItem_Ta1","Item_LingStone", 1);
	AddCostItem("FengShuiItem_Ta2","Item_LingStone", 1);
	AddCostItem("FengShuiItem_Ping1","Item_LingStone", 1);
	AddCostItem("FengShuiItem_Ding1","Item_LingStone", 1);
	AddCostItem("FengShuiItem_Bei1","Item_LingStone", 1);
	AddCostItem("FengShuiItem_ShiZi1","Item_LingStone", 1);
	AddCostItem("FengShuiItem_ShiTou1","Item_LingStone", 1);
	AddCostItem("FengShuiItem_TuHua1","Item_LingStone", 1);
	AddCostItem("FengShuiItem_ShuJi1","Item_LingStone", 1);
	AddCostItem("FengShuiItem_QiJu1","Item_LingStone", 1);
	AddCostItem("FengShuiItem_FuZhou1","Item_LingStone", 1);
	AddCostItem("FengShuiItem_Jian1","Item_LingStone", 1);
	AddCostItem("FengShuiItem_HuLu1","Item_LingStone", 1);
	AddCostItem("FengShuiItem_BaoBei1","Item_LingStone", 1);
	AddCostItem("FengShuiItem_SheLi1","Item_LingStone", 1);
	AddCostItem("Item_ZaoHuaYuLu","Item_LingStone", 1);
	AddCostItem("Item_LingMuXueJie","Item_LingStone", 1);
	AddCostItem("Item_EarthEssence","Item_LingStone", 1);
	AddCostItem("Item_EarthEssence1","Item_LingStone", 1);
	AddCostItem("Item_EarthEssence_1","Item_LingStone", 1);
	AddCostItem("Item_EarthEssence1_1","Item_LingStone", 1);
	AddCostItem("Item_LifeStream","Item_LingStone", 1);
	AddCostItem("Item_SoulPearl","Item_LingStone", 1);
	AddCostItem("Item_MonsterBlood","Item_LingStone", 1);
	AddCostItem("Item_WhiteHair","Item_LingStone", 1);
	AddCostItem("Item_LunHui_PerfectWorld","Item_LingStone", 1);
	AddCostItem("Item_LunHui_QiYuanZhiXin","Item_LingStone", 1);
	AddCostItem("Item_LunHui_DongFangHeShenZhen","Item_LingStone", 1);
	AddCostItem("Item_MuBai_BaiYuShi","Item_LingStone", 1);
	AddCostItem("Item_QingLianShan_SiXiang","Item_LingStone", 1);
	AddCostItem("Item_Yao_RabbitLuck","Item_LingStone", 1);
	AddCostItem("Item_Yao_WolfAtk","Item_LingStone", 1);
	AddCostItem("Item_Yao_SnakeHanLin","Item_LingStone", 1);
	AddCostItem("Item_Yao_BearPiMao","Item_LingStone", 1);
	AddCostItem("Item_Yao_TurtleKe","Item_LingStone", 1);
	AddCostItem("Item_Yao_TigerZhui","Item_LingStone", 1);
	AddCostItem("Item_Yao_CattleJiao","Item_LingStone", 1);
	AddCostItem("Item_Yao_ChickenGuan","Item_LingStone", 1);
	AddCostItem("Item_StoneCutter","Item_LingStone", 1);
	AddCostItem("Item_SewingDefender","Item_LingStone", 1);
	AddCostItem("Item_MillVell","Item_LingStone", 1);
	AddCostItem("SP_Sword2","Item_LingStone", 1);
	AddCostItem("SP_Sword1","Item_LingStone", 1);
	AddCostItem("SP_Sword3","Item_LingStone", 1);
	AddCostItem("SP_Sword4","Item_LingStone", 1);  
--[[	AddCostItem("Item_FeiLeather","Item_LingStone", 1);
	AddCostItem("Item_LuShuLeather","Item_LingStone", 1);
	AddCostItem("Item_YaoLeather","Item_LingStone", 1);  
	AddCostItem("Item_YaoLeather1","Item_LingStone", 1);---]]
	AddCostItem("Item_StarEssence","Item_LingStone", 1);
	AddCostItem("Item_SkyStone","Item_LingStone", 1);
	AddCostItem("Item_ExtremeJade","Item_LingStone", 1);
	AddCostItem("Item_HardWood","Item_LingStone", 1);
	AddCostItem("Item_ParasolWood","Item_LingStone", 1);
	AddCostItem("Item_DragonShit","Item_LingStone", 1);
	AddCostItem("Item_GodPractice_MiJuan","Item_LingStone", 1);
	AddCostItem("Item_GodPractice_MiJuan_1","Item_LingStone", 1);
	AddCostItem("Item_GodPractice_MiJuan_2","Item_LingStone", 1);
	AddCostItem("Item_GodPractice_MiJuan_3","Item_LingStone", 1);
	AddCostItem("Item_GodPractice_MiJuan_4","Item_LingStone", 1);
	AddCostItem("Item_GodPractice_MiJuan_6","Item_LingStone", 1);
	AddCostItem("Item_God_Guard1","Item_LingStone", 1);
	AddCostItem("Item_God_Guard2","Item_LingStone", 1);
	AddCostItem("Item_God_Guard3","Item_LingStone", 1);
	AddCostItem("Item_StoneBox","Item_LingStone", 1);
	AddCostItem("Item_StoneBox1","Item_LingStone", 1);
	AddCostItem("Item_E_FaBaoBox","Item_LingStone", 1);
	AddCostItem("Item_E_DanBox","Item_LingStone", 1);
	AddCostItem("Item_E_MiJiBox","Item_LingStone", 1);
	AddCostItem("Item_E_FuBox","Item_LingStone", 1);
	AddCostItem("Item_StoneBox2","Item_LingStone", 1);
	AddCostItem("Item_Baobeier","Item_LingStone", 1);
	AddCostItem("Item_LunHui_Box1","Item_LingStone", 1);
	AddCostItem("Item_LunHui_Box2","Item_LingStone", 1);
	AddCostItem("Item_ZuShiZhiCi","Item_LingStone", 1);
	AddCostItem("Item_SuoYingZhiJuan","Item_LingStone", 1);
	AddCostItem("Item_GodPractice_MiJuan_5","Item_LingStone", 1);
	AddCostItem("Item_God_GongAll","Item_LingStone", 1);
	AddCostItem("Item_SpringBox","Item_LingStone", 1);
	AddCostItem("Item_SuperPartItem","Item_LingStone", 1);
	AddCostItem("Item_Yingbi1","Item_LingStone", 1);
	AddCostItem("Item_Yingbi2","Item_LingStone", 1);
	AddCostItem("Item_Yingbi3","Item_LingStone", 1);
	AddCostItem("Item_YuanHunLu","Item_LingStone", 1);
	AddCostItem("Item_XieHunLu","Item_LingStone", 1);
	AddCostItem("Item_YanDaoGuo","Item_LingStone", 1);
	AddCostItem("Item_QieDaoGuo","Item_LingStone", 1);
	AddCostItem("Item_XianDaoShenNian","Item_LingStone", 1);
	AddCostItem("Item_XianDaoXieNian","Item_LingStone", 1);
	AddCostItem("Item_Cinnabar","Item_LingStone", 1);
	AddCostItem("Item_SnakeGallbladder","Item_LingStone", 1);
	AddCostItem("Item_BearGallbladder","Item_LingStone", 1);
	AddCostItem("Item_WinterWarm","Item_LingStone", 1);
	AddCostItem("Item_SummerHerb","Item_LingStone", 1);
	AddCostItem("Item_BoarMeat","Item_LingStone", 1);
	AddCostItem("Item_FrogMeat","Item_LingStone", 1);
	AddCostItem("Item_TurtleMeat","Item_LingStone", 1);
	AddCostItem("Item_BearMeat","Item_LingStone", 1);
	AddCostItem("Item_Beef","Item_LingStone", 1);
	AddCostItem("Item_RabbitMeat","Item_LingStone", 1);
	AddCostItem("Item_ChickenMeat","Item_LingStone", 1);
	AddCostItem("Item_WolfMeat","Item_LingStone", 1);
	AddCostItem("Item_FishMeat","Item_LingStone", 1);
	AddCostItem("Item_SnakeMeat","Item_LingStone", 1);
	AddCostItem("Item_CatMeat","Item_LingStone", 1);
	AddCostItem("Item_TigerMeat","Item_LingStone", 1);
	AddCostItem("Item_ChickenEgg","Item_LingStone", 1);
	AddCostItem("Item_SnakeEgg","Item_LingStone", 1);
	AddCostItem("Item_TurtleEgg","Item_LingStone", 1);
	
--[[	AddCostItem("Item_BoarLeather","Item_LingStone", 1);
	AddCostItem("Item_RabbitLeather","Item_LingStone", 1);
	AddCostItem("Item_BearLeather","Item_LingStone", 1);
	AddCostItem("Item_WolfLeather","Item_LingStone", 1);
	AddCostItem("Item_CattleLeather","Item_LingStone", 1);
	AddCostItem("Item_TigerLeather","Item_LingStone", 1);---]]

	AddCostItem("Item_God_ZhiNianJieJing","Item_LingStone", 1);
	AddCostItem("Item_SoulCrystalYou","Item_LingStone", 1);
	AddCostItem("Item_SoulCrystalNing","Item_LingStone", 1);
	AddCostItem("Item_SoulCrystalLing","Item_LingStone", 1);
	AddCostItem("Item_SoulCrystalYuanLing","Item_LingStone", 1);
	AddCostItem("Item_Yao_CatSoul","Item_LingStone", 1);
	AddCostItem("Item_IronRock","Item_LingStone", 1);
	AddCostItem("Item_CopperRock","Item_LingStone", 1);
	AddCostItem("Item_SilverRock","Item_LingStone", 1);
	AddCostItem("Item_DarksteelRock","Item_LingStone", 1);
	AddCostItem("Item_BrownRock","Item_LingStone", 1);
	AddCostItem("Item_GrayRock","Item_LingStone", 1);
	AddCostItem("Item_Marble","Item_LingStone", 1);
	AddCostItem("Item_Jade","Item_LingStone", 1);
	AddCostItem("Item_LingStone","Item_LingStone", 1);
	AddCostItem("Item_Wood","Item_LingStone", 1);
	AddCostItem("Item_LingWood","Item_LingStone", 1);
	AddCostItem("Item_HorribleMeal","Item_LingStone", 1);
	AddCostItem("Item_GuanyinMud","Item_LingStone", 1);
	AddCostItem("Item_Garbage","Item_LingStone", 1);
	AddCostItem("Item_Shit","Item_LingStone", 1);
	AddCostItem("Item_Firecracker","Item_LingStone", 1);
	AddCostItem("Item_Jiaozi","Item_LingStone", 1);
	AddCostItem("Item_FunPainting","Item_LingStone", 1);
	AddCostItem("Item_FunPoem","Item_LingStone", 1);
	AddCostItem("Item_FunMusic","Item_LingStone", 1);
	AddCostItem("Item_FunChess","Item_LingStone", 1);
	AddCostItem("Item_OldSchool_Letter","Item_LingStone", 1);
	AddCostItem("Item_StrangeMush","Item_LingStone", 1);
	AddCostItem("Item_AuctionPaper","Item_LingStone", 1);
	AddCostItem("Item_FirecrackerShit","Item_LingStone", 1);
	AddCostItem("Item_BossFeng_FengYin","Item_LingStone", 1);
	AddCostItem("Item_BossZhuLong_FengYin","Item_LingStone", 1);
	AddCostItem("Item_LingWater","Item_LingStone", 1);
	AddCostItem("Item_Yao_BoarMeat","Item_LingStone", 1);
	AddCostItem("Item_JadeEssence","Item_LingStone", 1);
	AddCostItem("Item_StoneEssence","Item_LingStone", 1);
	AddCostItem("Item_AnimalBox","Item_LingStone", 1);
	AddCostItem("Item_NormalAnimalBox","Item_LingStone", 1);
	AddCostItem("Item_BodyAnimalBox","Item_LingStone", 1);

end