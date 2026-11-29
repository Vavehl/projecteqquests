-- Miadera Shadowfyre (Paineel) - The Summoning of Terror (cleric)
-- Live: hand in the four reagents at Amiable or better, receive a Mundane Mask,
-- and an Avatar of Terror is summoned in the next room to forge it.
-- items: 10523, 19032, 14110, 14109, 14106

local AVATAR_OF_TERROR = 75165; -- Avatar_of_Terror

function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Ahhhahahaha! The terror that lays over this city like a blanket tingles my bones with vigor. I seek a fellow apostle of Cazic-Thule to assist me in the [" .. eq.say_link("summoning of Terror") .. "].");
	elseif(e.message:findi("summoning of terror")) then
		e.self:Say("It will be a frightfully fulfilling summons. To do this, I need an eye of urd, some basalt drake scales, the lens of Lord Soptyvr, and a lock of widowmistress hair.");
	end
end

function event_trade(e)
	local item_lib = require("items");

	if(e.other:GetFaction(e.self) < 5 and item_lib.check_turn_in(e.trade, {item1 = 10523, item2 = 19032, item3 = 14110, item4 = 14109})) then -- Eye of Urd, Basalt Drake Scales, Lens of Lord Soptyvr, Widowmistress Hair
		e.self:Say("Yes! Can you feel the terror in the air, prickling your flesh, and standing your hair on end? The chanters have summoned the avatar of Terror! Quickly take this mundane mask to him and he shall forge it into a valuable symbol to be worn by loyal apostles of Terror!");
		e.other:SummonItem(14106); -- Item: Mundane Mask
		e.other:Ding();
		-- Live: Heretics better; the four others worse. Amounts follow The Summoning of Dread.
		e.other:Faction(265,400,0); -- Faction: Heretics
		e.other:Faction(242,-400,0); -- Faction: Deepwater Knights
		e.other:Faction(254,-400,0); -- Faction: Gate Callers
		e.other:Faction(231,-400,0); -- Faction: Craftkeepers
		e.other:Faction(233,-400,0); -- Faction: Crimson Hands
		e.other:AddEXP(1000);
		eq.unique_spawn(AVATAR_OF_TERROR,0,0,420,1163,-37,128); -- in the room east of the temple, facing its doorway
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

-- END of FILE Zone:paineel  ID:75070 -- Miadera_Shadowfyre
