local zuiDRSXG = GameMain:GetMod("zuiDRSXG");--先注册一个新的MOD模块

function zuiDRSXG:OnEnter()
	
	CS.XiaWorld.GameDefine.SchoolMaxNpc = {1000,1000,10000,100000};
	print("门派最大人数修改为: 36 ");

	CS.XiaWorld.GameDefine.SchoolMaxDNpc = {1000,1000,10000,100000};
	print("门派最大人数修改为: 36");

end


