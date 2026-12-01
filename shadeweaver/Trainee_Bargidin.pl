# Saurek Scales
sub EVENT_SAY {
  if ($text=~/hail/i) {
    quest::say("Alas, I have little will to talk right now. It is a [sad time].");
  }
  elsif ($text=~/sad time/i) {
    quest::say("My good friend Torin ventured into the thicket alone a few days ago. There's been no sign of him since. I fear the [saurek deathmaws] have done him in.");
  }
  elsif ($text=~/deathmaw/i) {
    quest::say("The deathmaws would be the only creature in the thicket that could possibly kill Torin. He could handle just about any other hopper, but few can survive a deathmaw attack. [Reward] or no, I vow I will someday slay those beasts... I'll kill them if it's the last thing I do.");
  }
  elsif ($text=~/reward/i) {
    quest::say("Tarief has offered a pair of masterfully tailored leggings to anyone who can provide him with four saurek deathmaw scales. If you decide to undertake such a dangerous task, please try to find out what happened to Torin. He deserves a good burial at least.");
  }
}
#END of FILE Zone:shadeweaver  ID:165135 -- Trainee_Bargidin
