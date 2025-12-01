--控神术
local tbTable = GameMain:GetMod("MagicHelper")
local jdMagic = tbTable:GetMagic("GongNihilism_MagicKSS")

function jdMagic:Init()
end

function jdMagic:EnableCheck(npc)
	return true
end

function jdMagic:TargetCheck(key, t)	
	local npc = t
	tLuaHelper = t.LuaHelper
	if (t.Camp == g_emFightCamp.Player) then
		return true
	end
	if (tLuaHelper:IsDisciple() and not t:CheckHealthState(g_emNpcHealthState.Downed) and not t:CheckHealthState(g_emNpcHealthState.Coma)) then
		return true
	end
	return true;
end

function jdMagic:MagicEnter(IDs, IsThing)
	self.targetId = IDs[0]
  local target = ThingMgr:FindThingByID(self.targetID)
  if target then
    target.Lock:Lock(self.bind)
  end
end

function jdMagic:MagicStep(dt, duration)
	self:SetProgress(duration/self.magic.Param1)
	if duration >= self.magic.Param1  then
		return 1
	end
	return 0
end

function jdMagic:MagicLeave(success)
  local target = ThingMgr:FindThingByID(self.targetId)
  if target then
    target.Lock:UnLock(self.bind)
  end
  if target then
	local part = target.PropertyMgr.BodyData:GetPart("Brain");
	local damages = part.Damages
	local count = damages.Count
	for i=1,count do
		if damages[i-1].def.Name == "LostSoul" then
			target.PropertyMgr.BodyData:RemoveDamage(damages[i-1])
			return 0
		end
	end
	target:AddDamage( "Brain", "LostSoul", 1.0);
  end
end

function jdMagic:OnGetSaveData()
	
end

function jdMagic:OnLoadData(tbData,IDs, IsThing)	
	self.targetId = IDs[0]
end
