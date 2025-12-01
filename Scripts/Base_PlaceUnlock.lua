local NihilismPlaceUnlock = GameMain:GetMod("NihilismCity");

function NihilismPlaceUnlock:OnStep()
	CS.XiaWorld.PlacesMgr.Instance:UnLockPlace("NihilismCity")
end