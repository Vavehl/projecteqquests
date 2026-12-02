-- Avatar of Terror (Paineel) - The Summoning of Terror (cleric)
-- Summoned by Miadera Shadowfyre. Forges the Mundane Mask into a Terror Forged Mask,
-- then departs. Shouts on a timer and despawns if no one brings the mask.
-- items: 14106, 14108

local shout_count = 0;

function event_spawn(e)
	shout_count = 0;
	eq.set_timer("shout", 17000);
end

function event_timer(e)
	if(e.timer == "shout") then
		shout_count = shout_count + 1;
		e.self:Shout("Grrrraaaarrrrg! The stench of fear permeates the walls of this city! I will forge one item for the faithful of our Lord Cazic-Thule! Make haste! My time here is short!");
		if(shout_count >= 10) then
			eq.depop();
		end
	end
end

function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("I haven't much time mortal. Do you bring Terror?");
	end
end

function event_trade(e)
	local item_lib = require("items");

	if(item_lib.check_turn_in(e.trade, {item1 = 14106})) then -- Mundane Mask
		e.self:Say("I grant you a mask crafted with my own essence! Wear it in honor of your devotion to our Lord Cazic Thule!");
		e.other:SummonItem(14108); -- Item: Terror Forged Mask
		e.other:Ding();
		-- Live: Heretics better; the four others worse. Amounts follow the Avatar of Dread.
		e.other:Faction(265,50,0); -- Faction: Heretics
		e.other:Faction(242,-50,0); -- Faction: Deepwater Knights
		e.other:Faction(254,-50,0); -- Faction: Gate Callers
		e.other:Faction(231,-50,0); -- Faction: Craftkeepers
		e.other:Faction(233,-50,0); -- Faction: Crimson Hands
		e.other:AddEXP(1000);
		eq.depop();
	end
	item_lib.return_items(e.self, e.other, e.trade)
end
