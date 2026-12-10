local mymod = GameMain:NewMod("mymod")

function mymod:OnSetHotKey()  
	local HotKey = { {ID = "MoveItem" , Name = "移动物品" , Type = "Mod", InitialKey1 = "LeftAlt+C" },{ID = "MoveOneItem" , Name = "拆分移动物品" , Type = "Mod", InitialKey1 = "LeftAlt+X" },{ID = "ConbineItem" , Name = "合并物品" , Type = "Mod", InitialKey1 = "LeftAlt+D" }}
	return HotKey
end

function mymod:OnHotKey(ID,state)
	if state == "down" then
		if ID == "MoveItem" then
			local item = world:GetSelectThing()
			if item == nil or item.ThingType == g_emThingType.Npc then
				world:ShowMsgBox("请选择一个物品","提示")
			else
				local key = CS.UI_WorldLayer.Instance.MouseGridKey
				if CS.XiaWorld.World.Instance.map.Things:GetItemAtGrid(key) ~= nil then
					world:ShowMsgBox("鼠标所在的位置已有物品","提示")
					return
				end
				item:PickUp()
				item:SetPostion(key,false,true,true,true)
				item:FixPosition()
			end
		end
		if ID == "MoveOneItem" then
			local item = world:GetSelectThing()
			if item == nil or item.ThingType == g_emThingType.Npc then
				world:ShowMsgBox("请选择一个物品","提示")
				return
			end
			if item.def.MaxStack == 1 then
				world:ShowMsgBox("不可拆分的物品","提示")
				return
			end
			local key = CS.UI_WorldLayer.Instance.MouseGridKey
			if CS.XiaWorld.World.Instance.map.Things:GetItemAtGrid(key) ~= nil then
				world:ShowMsgBox("鼠标所在的位置已有物品","提示")
				return
			end
			item:SubCount(1)
			CS.XiaWorld.ThingMgr.Instance:AddItemThing(key,item.def.Name,nil)
		end
		if ID == "ConbineItem" then
			local Things = CS.XiaWorld.UILogicMode_Select.Instance.SelectThings
			if Things.Count == 0 then
				world:ShowMsgBox("请选择一个物品","提示")
				return
			end
			if Things.Count == 1 then
				world:ShowMsgBox("选择多个同类物品才可合并","提示")
				return
			end
			local allcount = 0
			local name = nil
			for i,v in pairs(Things) do
				if v.def.MaxStack == 1 then
					world:ShowMsgBox("不可合并的物品","提示")
					return
				end
				if name == nil then
					name = v.def.Name
				else
					if name ~= v.def.Name then
						world:ShowMsgBox("不是同类物品","提示")
						return	
					end
				end
			end
			local i = Things.Count
			while i > 0 do 
				i = i - 1
				allcount = Things[i].Count + allcount
				if i == 0 then
					Things[i]:ChangeCount(allcount)
				else
					Things[i]:ChangeCount(0)
				end
				
			end
		end
	end
end
