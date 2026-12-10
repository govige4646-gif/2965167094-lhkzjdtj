local CangJingGeKuoRong7 = GameMain:GetMod("CangJingGeKuoRong7");


function CangJingGeKuoRong7:OnEnter()
	--藏经阁建筑上限
	xlua.private_accessible(CS.CangJingGeMgr)
	CS.CangJingGeMgr.Instance.BOOK_SHELF_MEMORY = 500000
	CS.CangJingGeMgr.Instance:ResetBookSelf()
end