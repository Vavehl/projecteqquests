-- Saurek Scales
-- items: 30861, 30870, 30862, 30867, 30863, 30866
local count = 0;

local lessons = {
	"It is important for us to hunt well and provide food to our brethren. Use stealth to surprise your opponent and attack them from behind. This is a vital tactic for the Taruun.",
	"Taking a spit with you into battle allows you to cook the meat you find in the field. This will help sustain your companions as well as yourself.",
	"Remember to try to maneuver behind your opponent, attack with wisdom and cunning.",
	"We must clear out the hoppers that attack us. These beasts can become very dangerous if they are left to breed. We have already lost many of our brethren to the larger ones.",
	"It is important for us to stay light and nimble on our feet. Do not overburden yourself with equipment you have no need for.",
	"Avoid heavier armor, let the Khala Dun take the brunt of the blows while you maneuver behind the enemy. If they focus their attacks on you, it is wise to retreat until your companions are able to distract them from you.",
	"Remember your honor. Do not lay claim to a kill that does not belong to you. Both victory and spoils belong to the one who has initiated the battle.",
	"Pay close attention to your surroundings. When you are in danger, it is best to know the quickest way back to safety.",
};

function event_spawn(e)
	eq.set_timer("tarief", 180 * 1000);
end

function event_timer(e)
	if e.timer == "tarief" then
		count = count + 1;
		e.self:Say(lessons[count]);
		if count == #lessons then
			count = 0;
		end
	end
end

function event_say(e)
	if e.message:findi("hail") then
		e.self:Say("Well met, have you [come to aid] us in hunting the hoppers of the thicket?");
	elseif e.message:findi("come to aid") then
		e.self:Say("If you are preparing to hunt, then there are a few things you should know. Some of the hoppers have unique abilities. Knowledge of these abilities can mean the difference between life and death. I will tell you a little bit about them if you [wish to listen].");
	elseif e.message:findi("wish to listen") then
		e.self:Say("A wise choice, it is good to learn all that you can of the prey before initiating the hunt. Such a tactic is vital when you set out for larger game. Learn of your prey's strengths and weaknesses and you shall have the upper hand. Saureks may all seem similar to one another at first glance, but this is not the case. Such a mistake has left many Taruun dead. I have learned that the darkclaw saureks have venom dripping from their claws. There are a few other [unique qualities] to the saureks as well.");
	elseif e.message:findi("unique qualities") then
		e.self:Say("Each of the saureks have their own unique set of scales. I am able to tell which saurek my trainees have managed to hunt successfully by the scale they return to me. Feel free to join in our lesson or the hunt. I hope that you will benefit from my advice. Hunt well, " .. e.other:GetCleanName() .. ".");
	end
end

function event_trade(e)
	local item_lib = require("items");
	local name = e.other:GetCleanName();

	if item_lib.check_turn_in(e.trade, {item1 = 30861, item2 = 30861, item3 = 30861, item4 = 30861}) then -- Saurek Hopper Scales
		e.self:Say("What have we here? Aha! Look here everyone. " .. name .. " has returned victorious! Well done. You are entitled to the reward for slaying the Saurek Hoppers. I hope all my trainees turn out as skilled as you. Perhaps you should consider hunting more difficult prey from now on.");
		e.self:Emote("hands " .. name .. " a pair of masterfully tailored hunting boots.");
		e.other:Faction(1513, 10); -- Guardians of Shar Vahl
		e.other:QuestReward(e.self, 0, 0, 0, 0, 30870, 2500); -- Hunting Leather Boots
	elseif item_lib.check_turn_in(e.trade, {item1 = 30862, item2 = 30862, item3 = 30862, item4 = 30862}) then -- Saurek Darkclaw Scales
		e.self:Say("So the hunter returns victorious. Well done! You have earned yourself a hunting bracer to protect you from the claws of the hoppers. I am sure many of your companions will revel in the feast you are able to provide them with the meat you have collected.");
		e.other:Faction(1513, 10); -- Guardians of Shar Vahl
		e.other:QuestReward(e.self, 0, 0, 0, 0, 30867, 2500); -- Hunting Leather Bracer
	elseif item_lib.check_turn_in(e.trade, {item1 = 30863, item2 = 30863, item3 = 30863, item4 = 30863}) then -- Saurek Shredder Scales
		e.self:Emote("blinks in astonishment. 'Perhaps the true shredder was you this time around, " .. name .. ".' He chuckles, 'Well done, you have earned the reward.'");
		e.self:Emote("hands " .. name .. " a pair of masterfully tailored hunting sleeves.");
		e.self:Say("Be sure to have your battle wounds tended to. I am sure you have many scars to show from hunting those shredders.");
		e.other:Faction(1513, 10); -- Guardians of Shar Vahl
		e.other:QuestReward(e.self, 0, 0, 0, 0, 30866, 2500); -- Hunting Leather Sleeves
	end
	-- Saurek Deathmaw Scales (30864) -> Hunting Leather Leggings is not in the PEQ database.
	-- I'm not even sure this quest was ever able to be completed on live?

	item_lib.return_items(e.self, e.other, e.trade);
end
