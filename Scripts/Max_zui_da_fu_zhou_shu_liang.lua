local activeAllSpell = GameMain:NewMod("activeAllSpell")

function activeAllSpell:OnInit()
   local Event = GameMain:GetMod("_Event");
   Event:RegisterEvent(g_emEvent.SelectNpc,
                       function(evt, item, objs)
                          self:UpdateNpcActiveFuCount(item)
                       end, "activeAllSpell");
end

function activeAllSpell:UpdateNpcActiveFuCount(npc)
   if not npc or npc.ThingType ~= g_emThingType.Npc or npc.IsPuppet then
      return
   end

   npc:SetAddActiveFuCount(2 - npc.AddActiveFuCount)
end
