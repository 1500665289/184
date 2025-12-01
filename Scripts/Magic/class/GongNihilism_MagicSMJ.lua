-- 噬灭诀
local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("GongNihilism_MagicSMJ");

function tbMagic:Init()
end

function tbMagic:TargetCheck(k, t)
	local tLuaHelper = t.LuaHelper
	return true;
end

function tbMagic:MagicEnter(IDs, IsThing)
	self.TargetID = IDs[0];
end

function tbMagic:MagicStep(dt, duration)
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
		local N3 = target:GetProperty("NpcFight_FabaoPowerAddP");
		local N4 = target:GetProperty("NpcFight_FabaoLingRecoverAddP");
		local N5 = target:GetProperty("NpcFight_FabaoMaxLingAddP");
		local N6 = target:GetProperty("NpcFight_ShieldConversionRateAddP");
		local N7 = target:GetProperty("ToleranceTMin");
		local N8 = target:GetProperty("ToleranceTMax");
		local N9 = target:GetProperty("FabaoMake_SuccessRateAddV");
		local N10 = target:GetProperty("DanMake_SuccessRateAddV");
		local N11 = target:GetProperty("WorldMapFlySpeedAddP");
		local N12 = target:GetProperty("NpcFight_FabaoFlySpeedAddP");
		local N13 = target:GetProperty("NpcFight_FabaoTurnSpeedAddP");
		local N14 = target:GetProperty("LingAbsorbSpeed");
		local N15 = target:GetProperty("FabaoMake_QualityAddV");
		local N16 = target:GetProperty("FabaoMake_LingInheritRateAddV");
		local N17 = target:GetProperty("FabaoMake_SpeedAddV");
		local N18 = target:GetProperty("MindStateBaseValue");
		local N19 = target:GetProperty("NpcFight_FabaoTrailingLengthAddP");
		local N20 = target:GetProperty("NpcFight_FabaoLingRecoverK");
		local N21 = target:GetProperty("NpcFight_SpellCastTimeAddP");
		local N22 = target:GetProperty("DanMake_SpeedAddV");
		local N23 = target:GetProperty("DanMake_YieldAddP");
		local N24 = target:GetProperty("BaseEmotionAddV");
		local N25 = target:GetProperty("DeepPracticeSpeedSpecialCoefficient");
		local N26 = target:GetProperty("PainTolerance");
		local N27 = target:GetProperty("RecoveryPower");
		local N28 = target:GetProperty("NpcFight_FabaoRepelResistanceAddV");
		local N29 = target:GetProperty("PotentialOfBasepracticeAddValue");
		local N30 = target:GetProperty("NutritionToJingYuanK");
		local N31 = target:GetProperty("MoveSpeed");
		local N32 = target:GetProperty("NpcFight_SpellPowerAddP");
		local N33 = target:GetProperty("NpcFight_SpellLingCostAddP");
		local N34 = target:GetProperty("MagicDamageRecoveryPowerAddV");
		local N35 = target:GetProperty("NpcFight_FabaoNum");
		local N36 = target:GetProperty("FabaoMake_TwelveRateChance");
		local N37 = target:GetProperty("NpcFight_SpellCoolDownAddP");
		local N38 = target:GetProperty("NpcFight_SneakValue");
		local N39 = target:GetProperty("NpcFight_ZhenEnginePower");
		local N40 = target:GetProperty("NpcFight_ZhenKeyPointNum");
		local N41 = target:GetProperty("NpcFight_ShieldResistanceToJin");
		local N42 = target:GetProperty("NpcFight_ShieldResistanceToMu");
		local N43 = target:GetProperty("NpcFight_ShieldResistanceToShui");
		local N44 = target:GetProperty("NpcFight_ShieldResistanceToHuo");
		local N45 = target:GetProperty("NpcFight_ShieldResistanceToTu");
		local N46 = target:GetProperty("ComfyTMin");
		local N47 = target:GetProperty("ComfyTMax");
		self.bind.PropertyMgr:ModifierProperty("NpcLingMaxValue",N1*1,0,0,0);
		npc.LuaHelper:AddPracticeResource("Ling",N1*1);
		self.bind.PropertyMgr:ModifierProperty("MaxAge",N2*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_FabaoPowerAddP",N3*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_FabaoLingRecoverAddP",N4*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_FabaoMaxLingAddP",N5*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_ShieldConversionRateAddP",N6*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("ToleranceTMin",-N7*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("ToleranceTMax",N8*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("FabaoMake_SuccessRateAddV",N9*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("DanMake_SuccessRateAddV",N10*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("WorldMapFlySpeedAddP",N11*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_FabaoFlySpeedAddP",N12*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_FabaoTurnSpeedAddP",N13*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("LingAbsorbSpeed",N14*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("FabaoMake_QualityAddV",N15*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("FabaoMake_LingInheritRateAddV",N16*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("FabaoMake_SpeedAddV",N17*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("MindStateBaseValue",N18*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_FabaoTrailingLengthAddP",N19*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_FabaoLingRecoverK",N20*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_SpellCastTimeAddP",N21*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("DanMake_SpeedAddV",N22*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("DanMake_YieldAddP",N23*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("BaseEmotionAddV",N24*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("DeepPracticeSpeedSpecialCoefficient",N25*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("PainTolerance",N26*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("RecoveryPower",N27*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_FabaoRepelResistanceAddV",N28*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("PotentialOfBasepracticeAddValue",N29*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NutritionToJingYuanK",N30*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("MoveSpeed",N31*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_SpellPowerAddP",N32*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_SpellLingCostAddP",N33*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("MagicDamageRecoveryPowerAddV",N34*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_FabaoNum",N35*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("FabaoMake_TwelveRateChance",N36*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_SpellCoolDownAddP",N37*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_SneakValue",N38*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_ZhenEnginePower",N39*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_ZhenKeyPointNum",N40*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_ShieldResistanceToJin",N41*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_ShieldResistanceToMu",N42*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_ShieldResistanceToShui",N43*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_ShieldResistanceToHuo",N44*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_ShieldResistanceToTu",N45*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("ComfyTMin",-N46*1,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("ComfyTMax",N47*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcLingMaxValue",-N1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("MaxAge",-N2,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_FabaoPowerAddP",-N3*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_FabaoLingRecoverAddP",-N4*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_FabaoMaxLingAddP",-N5*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_ShieldConversionRateAddP",-N6*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("ToleranceTMin",N7*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("ToleranceTMax",-N8*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("FabaoMake_SuccessRateAddV",-N9*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("DanMake_SuccessRateAddV",-N10*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("WorldMapFlySpeedAddP",-N11*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_FabaoFlySpeedAddP",-N12*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_FabaoTurnSpeedAddP",-N13*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("LingAbsorbSpeed",-N14*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("FabaoMake_QualityAddV",-N15*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("FabaoMake_LingInheritRateAddV",-N16*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("FabaoMake_SpeedAddV",-N17*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("MindStateBaseValue",-N18*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_FabaoTrailingLengthAddP",-N19*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_FabaoLingRecoverK",-N20*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_SpellCastTimeAddP",-N21*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("DanMake_SpeedAddV",-N22*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("DanMake_YieldAddP",-N23*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("BaseEmotionAddV",-N24*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("DeepPracticeSpeedSpecialCoefficient",-N25*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("PainTolerance",-N26*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("RecoveryPower",-N27*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_FabaoRepelResistanceAddV",-N28*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("PotentialOfBasepracticeAddValue",-N29*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NutritionToJingYuanK",-N30*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("MoveSpeed",-N31*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_SpellPowerAddP",-N32*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_SpellLingCostAddP",-N33*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("MagicDamageRecoveryPowerAddV",-N34*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_FabaoNum",-N35*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("FabaoMake_TwelveRateChance",-N36*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_SpellCoolDownAddP",-N37*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_SneakValue",-N38*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_ZhenEnginePower",-N39*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_ZhenKeyPointNum",-N40*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_ShieldResistanceToJin",-N41*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_ShieldResistanceToMu",-N42*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_ShieldResistanceToShui",-N43*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_ShieldResistanceToHuo",-N44*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcFight_ShieldResistanceToTu",-N45*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("ComfyTMin",N46*1,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("ComfyTMax",-N47*1,0,0,0);
		self.bind.LuaHelper:TriggerStory("GongNihilism_MagicSMJ");
		--CS.XiaWorld.ThingMgr.Instance:AddItemThing(ThingMgr:FindThingByID(self.TargetID).Key,"Item_Nihilism_Stone",Map,1,false)
		CS.XiaWorld.ThingMgr.Instance:RemoveThing(ThingMgr:FindThingByID(self.TargetID),false,true)
		target.LuaHelper:AddPracticeResource("Ling",-N1);
	end
end

function tbMagic:OnGetSaveData()
	return nil;	
end

function tbMagic:OnLoadData(tbData,IDs, IsThing)	
	self.TargetID = IDs[0]
end
