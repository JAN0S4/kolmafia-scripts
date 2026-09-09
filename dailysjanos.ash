#dailysJAN0S.ash
//cli_execute("autumnaton upgrade");
//revise this a little more
cli_execute("call advautomatisierung.ash mine");
if (have_effect($effect[Lucky!]) > 0)
{
	if (can_adventure($location[The Castle in the Clouds in the Sky (Top Floor)]))
	{
		adventure(1, $location[The Castle in the Clouds in the Sky (Top Floor)]);
	}
	else
	{
		adventure(1, $location[The Limerick Dungeon]);
	}
}
//add yam and swiss, in combination with pantsgiving? Since I can only get one per day, probably better not. Alternatives?
//PirateRealm may not work well with UltraHeart; reduce the number of casts by 1 or use it up beforehand
int mrstorecredit = 3;
//adjust the value if I also want to buy something else when needed
if (get_campground() contains $item[giant black monolith])
{
    print("Monolith already installed.", "blue");
}
else
{
	if (item_amount($item[giant black monolith]) == 0)
	{
		buy($coinmaster[Mr. Store 2002], 1, $item[giant black monolith]);
		mrstorecredit = mrstorecredit-1;
	}
    use(1, $item[giant black monolith]);
}
if (get_campground() contains $item[Meat Butler])
{
    print("Meat Butler already installed.", "blue");
}
else
{
    if (item_amount($item[Meat Butler]) == 0)
    {
        buy($coinmaster[Mr. Store 2002], 1, $item[Meat Butler]);
		mrstorecredit = mrstorecredit-1;
    }
    use(1, $item[Meat Butler]);
}
//add something similar for the sit course certificate that checks whether one of the three courses is selected and selects one if not; also for the model trainset (nothing in workshop), Apriling band helmet permanent effect, and Leprecondo
int i = 0;
int b = 0;
int c = 0;
int count = item_amount($item[autumn-aton]);
int leaves = item_amount($item[inflammable leaf]);
int resin = item_amount($item[distilled resin]);
cli_execute("set customCombatScript=default");
if (item_amount($item[fat stacks of cash]) > 0)
{
    cli_execute("faxbot mob penguin goon<!-- monsterid: 753 -->");
}
else
{
    cli_execute("faxbot four-shadowed mime");
}
cli_execute("call advautomatisierung.ash ja");
cli_execute("call advautomatisierung.ash psa");
//add a check that tests whether the zone is available and otherwise selects another one
//transfer this to other parts of the script after testing
if (resin > 0)
{
    print("You still have " + resin + " distilled resin in your inventory.");
    use(1, $item[distilled resin]);
}
else if (leaves >= 50)
{
    visit_url("campground.php?preaction=leaves");
    visit_url("choice.php?pwd&whichchoice=1510&option=1&leaves=50");
    print("50 leaves were processed into distilled resin."); 
    use(1, $item[distilled resin]);
}
else
{
    print("Not enough leaves! (" + leaves + "/50)");
}
// Recount leaves, since the amount may have changed
leaves = item_amount($item[inflammable leaf]);
// Day Shortener
if (leaves >= 222)
//angelbone halo is good for collecting spleen items (+77% drops), use it in Dinseylandfill and for smoke patches
//use this pattern to fight up to 4 flaming monstera per day and capture one of them with a lit leaf lasso; also fight and capture 1 flaming leaflet?
//or simply fight and capture 1x each of the 3 + fight 2x flaming monstera? Then during special events: fight 5x flaming monstera and 3x captured monsters
{
    visit_url("campground.php?preaction=leaves");
    visit_url("choice.php?pwd&whichchoice=1510&option=1&leaves=222");
    print("222 leaves were processed into a day shortener.", "green");
}
else
{
    print("Not enough leaves for a day shortener! (" + leaves + "/222)");
}
put_closet(item_amount($item[day shortener]), $item[day shortener]);
if (get_campground() contains $item[packet of mushroom spores]
 || get_campground() contains $item[Peppermint Pip Packet]
 || get_campground() contains $item[packet of rock seeds])
{
    cli_execute("garden pick");
}
for d from 1 to mrstorecredit
{
    buy($coinmaster[Mr. Store 2002], 1, $item[Spooky VHS Tape]);
}
int mouthwash = item_amount($item[Pork Elf mouthwash]);
if (mouthwash > 1)
{
    put_closet(1, $item[Pork Elf mouthwash]);
    int to_shop = item_amount($item[Pork Elf mouthwash]);
    if (to_shop > 0)
    {
        put_shop(0, to_shop, $item[Pork Elf mouthwash]);
        print("Placed " + to_shop + " Pork Elf mouthwash in store.");
    }
    take_closet(1, $item[Pork Elf mouthwash]);
}
visit_url("place.php?whichplace=speakeasy&action=olivers_pooltable");
put_closet(item_amount($item[whet stone]), $item[whet stone]);
put_shop( 0 , item_amount($item[milestone]), $item[milestone]);
cli_execute("devilcandyegg Daffy Taffy");
cli_execute("devilcandyegg Daffy Taffy");
cli_execute("devilcandyegg Daffy Taffy");
use(1, $item[BittyCar HotCar]);
use(1, $item[strange stalagmite]);
//use_skill( 1, $skill[ That's Not a Knife ] );
//autosell( 1, $item[soap knife]);
cli_execute("teatree cuppa Sobrie tea");
put_shop(0 , 1 , $item[cuppa Sobrie tea]);
//cli_execute("teatree cuppa Voraci tea"); 
//put_closet(item_amount($item[cuppa Voraci tea]), $item[cuppa Voraci tea]);
if (my_path() != $path[Legacy of Loathing])
{
	use_familiar($familiar[Skeleton of Crimbo Past]);
}
//add something here that only executes this when I am NOT on the Legacy of Loathing path; transfer this to other things
cli_execute("shower moxie");
//perhaps add Jurassic Parka spikes here?
outfit( "Standard" );
if (my_path() != $path[Legacy of Loathing])
{
//also remember the Four-Shadowed Mime stuff, make new skills, integrate mob penguins into the script, add one to the fax, and put Four-Shadowed Mime below at the Combat Lover's Locket?
	if (item_amount($item[Dish of Clarified Butter]) > 0)
	{
		set_property("choiceAdventure1310", "2");
		use(1, $item[Dish of Clarified Butter]);
	}
	for d from 1 to 2
	{
		if (item_amount($item[Dish of Clarified Butter]) > 1)
		{
			set_property("choiceAdventure1310", "3");
			use(1, $item[Dish of Clarified Butter]);
		}
	}
}
visit_url("runskillz.php?action=Skillz&whichskill=7589&quantity=5&pwd=" + my_hash());
//Heartstone luck
outfit( "Standard Sauceror" );
if (can_adventure($location[The Castle in the Clouds in the Sky (Top Floor)]))
{
    adventure(1, $location[The Castle in the Clouds in the Sky (Top Floor)]);
}
else
{
    adventure(1, $location[The Limerick Dungeon]);
}
use(1, $item[Clara's bell]);
adventure( 1, $location[ The Spooky Forest] );
put_shop(0 , 1 , $item[Spooky-Gro fertilizer]);
string last_zone = get_property("lastAdventure");
print("Last adventure: " + last_zone);
if (contains_text(last_zone, "Spooky Forest")) {
    int gegner = 342;
    visit_url("inventory.php?action=parachute");
    run_choice(1, "monid=" + gegner);
}
use(1, $item[government per-diem]);
use_skill( 1, $skill[ Aug. 2nd: Find an Eleven-Leaf Clover Day ] );
if (can_adventure($location[The Castle in the Clouds in the Sky (Top Floor)]))
{
    adventure(1, $location[The Castle in the Clouds in the Sky (Top Floor)]);
}
else
{
    adventure(1, $location[The Limerick Dungeon]);
}
cli_execute("aprilband item saxophone");
cli_execute("aprilband play saxophone");
if (can_adventure($location[The Castle in the Clouds in the Sky (Top Floor)]))
{
    adventure(1, $location[The Castle in the Clouds in the Sky (Top Floor)]);
}
else
{
    adventure(1, $location[The Limerick Dungeon]);
}
cli_execute("aprilband play saxophone");
if (can_adventure($location[The Castle in the Clouds in the Sky (Top Floor)]))
{
    adventure(1, $location[The Castle in the Clouds in the Sky (Top Floor)]);
}
else
{
    adventure(1, $location[The Limerick Dungeon]);
}
cli_execute("aprilband play saxophone");
if (can_adventure($location[The Castle in the Clouds in the Sky (Top Floor)]))
{
    adventure(1, $location[The Castle in the Clouds in the Sky (Top Floor)]);
}
else
{
    adventure(1, $location[The Limerick Dungeon]);
}
put_shop(0 ,item_amount($item[Mick's IcyVapoHotness Inhaler]) , $item[Mick's IcyVapoHotness Inhaler]);
put_shop(0 ,item_amount($item[cyclops eyedrops]) , $item[cyclops eyedrops]);
craft("cook", 1, $item[Yeast of Boris], $item[Yeast of Boris]);
if (item_amount($item[legendary noodles]) > 0 && item_amount($item[alien salad]) > 0) {
    craft("cook", 1, $item[legendary noodles], $item[alien salad]);
}
effect booze = $effect[ Ode to Booze ];
use_skill( 3, to_skill(booze) );
outfit( "Standard" );
for d from 1 to 6
{
	visit_url("runskillz.php?action=Skillz&whichskill=7579&quantity=1&pwd=" + my_hash());
	print("Created Pheromone Cocktail: " + d);
}
put_shop(0 ,item_amount($item[pheromone cocktail]) , $item[pheromone cocktail]);
for d from 1 to 6
{
	visit_url("runskillz.php?action=Skillz&whichskill=7577&quantity=1&pwd=" + my_hash());
	print("Created Blood Thinner: " + d);
}
put_shop(0 ,item_amount($item[blood thinner]) , $item[blood thinner]);
for d from 1 to 6
{
	visit_url("runskillz.php?action=Skillz&whichskill=7578&quantity=1&pwd=" + my_hash());
	print("Created Spinal Tapas: " + d);
}
put_shop(0 ,item_amount($item[spinal tapas]) , $item[spinal tapas]);
if (item_amount($item[photocopied monster]) > 0)
{
    if (item_amount($item[fat stacks of cash]) > 0)
    {
		cli_execute("set customCombatScript=mobpenguin");
        use(1, $item[photocopied monster]);
		cli_execute("set customCombatScript=default");
		put_shop(0 ,item_amount($item[sturdy Crimbo crate]) , $item[sturdy Crimbo crate]);
		put_shop(0 ,item_amount($item[dusty Crimbo crate]) , $item[dusty Crimbo crate]);
		put_shop(0 ,item_amount($item[battered Crimbo Crate]) , $item[battered Crimbo Crate]);
        // Case 1
    }
    else
    {
        use(1, $item[photocopied monster]);
        // Case 2
    }
}
visit_url("campground.php?action=monolith");
put_shop(0, 1, $item[mime soul fragment]);
cli_execute("photobooth item Sheriff badge");
cli_execute("photobooth item Sheriff pistol");
cli_execute("photobooth item Sheriff moustache");
equip($slot[acc1], $item[Sheriff badge]);
equip($item[Sheriff pistol]);
equip($slot[acc2], $item[Sheriff moustache]);
equip($item[can of mixed everything]);
equip($item[Camp Scout backpack]);
adv1($location[The Skeleton Store], 0, "");
adv1($location[The Skeleton Store], 0, "");
adv1($location[The Skeleton Store], 0, "");
equip($item[bat wings]);
outfit( "Standard" );
use(1, $item[Fleek™ mascara]);
use(1, $item[giant gnawing bone]);
use(1, $item[Pork Elf neti pot]);
//chew(3, $item[grim fairy tale]);
chew(4, $item[phosphor traces]);
//use(2, $item[mojo filter]);
//use(1, $item[mojo filter]);
use(1, $item[milk of magnesium]);
//chew(1, $item[grim fairy tale]);
//use(2, $item[clock]);
equip($item[left shark fin]);
outfit( "Scorched Skeleton Suit" );
drink(1, $item[elemental caipiroska]);
//SWITCH BETWEEN eye and a twist (6-9) and elemental caipiroska (5-7) AS NEEDED
//equip($item[tuxedo shirt]);
//drink(1, $item[Eye and a Twist]);
//drink(1, $item[Perfect dark and stormy]);
//drink(1, $item[Perfect cosmopolitan]);
drink(1, $item[Perfect mimosa]);
drink(1, $item[Perfect negroni]);
drink(1, $item[Perfect old-fashioned]);
drink(1, $item[Perfect paloma]);
//eat(1, $item[watermelon]);
//I currently have too many banana splits; change this when there are fewer, but use karma shawarma again soon
eat(3, $item[banana split]);
cli_execute("hottub");
use_skill( 1, $skill[ Aug. 3rd: Watermelon Day! ] );
if (my_fullness() > 0)
{
    use_skill(1, to_skill($effect[Lost Stomach]));
}
use_skill( 1, $skill[ Aug. 25th: Banana Split Day! ] );
use_skill( 1, $skill[ Aug. 24th: Waffle Day! ] );
outfit( "Standard" );
visit_url("runskillz.php?action=Skillz&whichskill=7590&quantity=5&pwd=" + my_hash());
//Heartstone buds
visit_url("runskillz.php?action=Skillz&whichskill=7591&quantity=5&pwd=" + my_hash());
//Heartstone buff
for d from 1 to 3
{
	visit_url("runskillz.php?action=Skillz&whichskill=7576&quantity=5&pwd=" + my_hash());
	print("Cast Sweat Equity: " + d);
}
//BCZ: Sweat Equity
for d from 1 to 3
{
	visit_url("runskillz.php?action=Skillz&whichskill=7575&quantity=5&pwd=" + my_hash());
	print("Cast Dial it up to 11: " + d);
}
//BCZ: Dial it up to 11
outfit( "Standard Sauceror" );
equip($item[Camp Scout backpack]);
equip($slot[acc1], $item[Cincho de Mayo]);
cli_execute("photobooth effect wild");
cli_execute("photobooth effect wild");
cli_execute("photobooth effect wild");
cli_execute("fortune buff familiar [beer batman thin]");
cli_execute("friars familiar");
use(1, $item[defective Game Grid token]);
//use(1, $item[Pork Elf toiletries kit]); this is now done automatically
use(1, $item[glenn's golden dice]);
use(1, $item[portable steam unit]);
use(1, $item[The Legendary Beat]);
if (my_path() != $path[Legacy of Loathing])
{
	use_familiar($familiar[Chest Mimic]);
}
cli_execute("mayam rings yam meat cheese yam");
cli_execute("mayam rings chair yam yam clock");
cli_execute("mayam rings fur lightning eyepatch explosion");
//cli_execute("aprilband item piccolo");
//cli_execute("aprilband play piccolo");
//cli_execute("aprilband play piccolo");
//cli_execute("aprilband play piccolo");
cli_execute("aprilband item quad tom");
//drums, because they are free fights and you can get a spice melange even with low +item% (it has happened to me once)
if (get_property("questS02Monkees") == "finished")
{
    cli_execute("mom stats");
}
cli_execute("pool 1");
cli_execute("pool 2");
cli_execute("pool 3");
//effect booze = $effect[ Ode to Booze ];
//use_skill( 3, to_skill(booze) )
//perhaps use this for pool?
adv1($location[An Unusually Quiet Barroom Brawl], 0, "");
adv1($location[An Unusually Quiet Barroom Brawl], 0, "");
adv1($location[An Unusually Quiet Barroom Brawl], 0, "");
//are the three fights with snowmen in the barroom not free?
//3 fights against barroom monsters, snowman-enchanting tophat for subsequent free fights (Everfull Dart Holster, Jokester's gun)
equip($item[snowman-enchanting tophat]);
equip($item[The Jokester's gun]);
adv1($location[An Unusually Quiet Barroom Brawl], 0, "");
equip($slot[acc1], $item[Everfull Dart Holster]);
adv1($location[An Unusually Quiet Barroom Brawl], 0, "");
cli_execute("parka stench");
adv1($location[An Unusually Quiet Barroom Brawl], 0, "");
put_shop(0 ,item_amount($item[ragged wool yarn]), $item[ragged wool yarn]);
//eat(1, $item[shadow bread]);
cli_execute("parka cold");
if (my_basestat($stat[muscle]) >= 200
 && my_basestat($stat[mysticality]) >= 200
 && my_basestat($stat[moxie]) >= 200)
{
    outfit("Hodgman's Regal Frippery");
}
equip($item[June cleaver]);
equip($item[surprisingly capacious handbag]);
equip($slot[acc1], $item[Cincho de Mayo]);
while (100.0 * my_hp() / my_maxhp() < 90 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
{
	use_skill(1, $skill[Cannelloni Cocoon]);
}
adv1($location[The Neverending Party], 0, "");
adv1($location[The Neverending Party], 0, "");
adv1($location[The Neverending Party], 0, "");
while (100.0 * my_hp() / my_maxhp() < 90 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
{
	use_skill(1, $skill[Cannelloni Cocoon]);
}
adv1($location[The Neverending Party], 0, "");
adv1($location[The Neverending Party], 0, "");
adv1($location[The Neverending Party], 0, "");
//eat legendary food if familiar XP from Chest Mimic is below 400
if (my_path() != $path[Legacy of Loathing])
{
	use_familiar($familiar[Skeleton of Crimbo Past]);
	cli_execute("rest");
}
while (have_skill($skill[Sweat Out Some Booze]) && to_int(get_property("sweat")) >= 25 && my_inebriety() > 0 && i < 1)
{
	use_skill(1, $skill[Sweat Out Some Booze]);
	print("Used Sweat Out Some Booze.");
	i = i + 1;
}
//banana splits are cheap in the mall
outfit( "Standard" );
cli_execute("fortune CWbot [beer batman thin]");
cli_execute("fortune CWbot [beer batman thin]");
cli_execute("fortune CWbot [beer batman thin]");
equip($item[gingerbread hoodie]);
equip($item[Cup of 13s]);
//the script had problems here again: "You need 1 more Cup of 13s to continue."
equip($slot[acc1], $item[lucky gold ring]);
equip($slot[acc2], $item[sour ball and chain]);
equip($slot[acc3], $item[Cincho de Mayo]);
equip($item[garbage sticker]);
//use_familiar($familiar[Chocolate Lab]);
if (my_path() != $path[Legacy of Loathing])
{
	use_familiar($familiar[mechanical songbird]);
	equip($familiar[Mechanical Songbird], $item[candy dog collar]);
}
//replaced with Mechanical Songbird because I do not need the ~+50% from Chocolate Lab
while (100.0 * my_hp() / my_maxhp() < 90 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
{
	use_skill(1, $skill[Cannelloni Cocoon]);
}
adv1($location[Gingerbread Civic Center], 1, "");
//skip 5 adv
adv1($location[Gingerbread Industrial Zone], 1, "");
adv1($location[Gingerbread Industrial Zone], 1, "");
adv1($location[Gingerbread Industrial Zone], 1, "");
//the NC was repeatedly activated too early again because of bat wings. This works like this
//problem: adv1 also counts other adventures such as June Cleaver NCs; Gingerbread City does not. Also, Mafia occasionally resets Set the Clock (the default setting)
adv1($location[Gingerbread Train Station], 1, "");
//noon nc in train station for candy
for d from 1 to 9
{
	adv1($location[Gingerbread Civic Center], 1, "");
}
outfit( "Gingerbread best" );
adv1($location[Gingerbread Upscale Retail District], 1, "");
put_closet(item_amount($item[fancy chocolate sculpture]), $item[fancy chocolate sculpture]);
outfit( "Standard" );
while (100.0 * my_hp() / my_maxhp() < 90 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
{
	use_skill(1, $skill[Cannelloni Cocoon]);
}
equip($item[gingerbread hoodie]);
equip($item[Cup of 13s]);
equip($slot[acc1], $item[lucky gold ring]);
equip($slot[acc2], $item[sour ball and chain]);
equip($slot[acc3], $item[Cincho de Mayo]);
equip($item[garbage sticker]);
for d from 1 to 9
{
	adv1($location[Gingerbread Industrial Zone], 1, "");
}
adv1($location[Gingerbread Sewers], 1, "");
if (my_path() != $path[Legacy of Loathing])
{
	equip($familiar[Mechanical Songbird], $item[ittah bittah hookah]);
	use_familiar($familiar[Skeleton of Crimbo Past]);
	cli_execute("rest");
}
outfit( "Standard" );
item [int] shop_items = {
    $item[gingerbread restraining order],
    $item[gingerbeard],
    $item[candy dress shoes],
    $item[tainted icing],
    $item[gingerservo],
    $item[candy dog collar],
    $item[sour ball and chain],
    $item[gingerbread hoodie],
    $item[sprinkle-begging cup]
};
foreach idx, it in shop_items
{
    int count = item_amount(it);
    if (count > 1)
    {
        put_closet(1, it);
        int to_shop = item_amount(it);
        if (to_shop > 0)
        {
            put_shop(0, to_shop, it);
        }
        take_closet(1, it);
    }
}
while (have_skill($skill[Sweat Out Some Booze]) && to_int(get_property("sweat")) >= 25 && my_inebriety() > 0 && b < 1)
{
	use_skill(1, $skill[Sweat Out Some Booze]);
	print("Used Sweat Out Some Booze.");
	b = b + 1;
}
outfit( "Cyberrealm" );
cli_execute("pingpong CWbot");
cli_execute("monorail");
if (my_path() != $path[Legacy of Loathing])
{
	use_familiar($familiar[Mechanical Songbird]);
	equip($familiar[Mechanical Songbird], $item[familiar-in-the-middle wrapper]);
}
use(1, $item[Sewing kit]);
use(3, $item[scroll of minor invulnerability]);
for d from 1 to 3
{
	visit_url("runskillz.php?action=Skillz&whichskill=7366&quantity=1&pwd=" + my_hash());
	print("Used Feel Peaceful: " + d);
}
for d from 1 to 3
{
	visit_url("runskillz.php?action=Skillz&whichskill=7361&quantity=1&pwd=" + my_hash());
	print("Used Feel Nervous: " + d);
}
while (can_adventure($location[Cyberzone 1]) || can_adventure($location[Cyberzone 2]) || can_adventure($location[Cyberzone 3]))
{
	while (100.0 * my_hp() / my_maxhp() < 25 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
	{
		use_skill(1, $skill[Cannelloni Cocoon]);
	}
	if (can_adventure($location[Cyberzone 1]))
	{
		print("Cyberzone 1", "blue");
		adv1($location[Cyberzone 1], 0, "");
	}
	while (100.0 * my_hp() / my_maxhp() < 25 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
	{
		use_skill(1, $skill[Cannelloni Cocoon]);
	}
	if (can_adventure($location[Cyberzone 2]))
	{
		print("Cyberzone 2", "blue");
		adv1($location[Cyberzone 2], 0, "");
	}
	while (100.0 * my_hp() / my_maxhp() < 25 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
	{
		use_skill(1, $skill[Cannelloni Cocoon]);
	}
	if (can_adventure($location[Cyberzone 3]))
	{
		print("Cyberzone 3", "blue");
		adv1($location[Cyberzone 3], 0, "");
	}
}
if(count > 0)
{
	cli_execute("autumnaton send " + $location[Shadow Rift]);
	print ("Sent");
}
if (my_path() != $path[Legacy of Loathing])
{
	equip($familiar[Mechanical Songbird], $item[ittah bittah hookah]);
}
item [int] schematics = {
	$item[dedigitizer schematic: brute force hammer],
	$item[dedigitizer schematic: digibritches],
	$item[dedigitizer schematic: pocket GPU],
	$item[dedigitizer schematic: zero-trust tanktop],
	$item[dedigitizer schematic: familiar-in-the-middle],
	$item[dedigitizer schematic: cryptocloak],
	$item[dedigitizer schematic: cybervisor],
	$item[dedigitizer schematic: malware injector],
	$item[dedigitizer schematic: trojan horseshoe],
	$item[dedigitizer schematic: retro floppy disk],
	$item[dedigitizer schematic: geofencing rapier],
	$item[dedigitizer schematic: geofencing shield],
	$item[dedigitizer schematic: hashing vise]
};
foreach idx, it in schematics {
	if (item_amount(it) > 0) {
		cli_execute("vise 1 " + it);
	}
}
put_closet(item_amount($item[intricate clockwork egg]), $item[intricate clockwork egg]);
put_shop(0, item_amount($item[ten-leaf clover]), $item[ten-leaf clover]);
if (my_path() != $path[Legacy of Loathing])
{
	use_familiar($familiar[Skeleton of Crimbo Past]);
	cli_execute("rest");
	//reduce this; there are far too many rests
}
while (100.0 * my_hp() / my_maxhp() < 90 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
{
	use_skill(1, $skill[Cannelloni Cocoon]);
}
use(2, $item[scroll of minor invulnerability]);
cli_execute("call Party.ash quest");
while (100.0 * my_hp() / my_maxhp() < 90 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
{
	use_skill(1, $skill[Cannelloni Cocoon]);
}
visit_url("inv_use.php?whichitem=" + $item[map to a candy-rich block].to_int());
cli_execute("call tricktreat.ash 3");
outfit( "Aftercore farming" );
put_closet(item_amount($item[Swizzler]), $item[Swizzler]);
put_shop( 0 , item_amount($item[thermos of brew]) , $item[thermos of brew]);
put_shop( 0 , item_amount($item[huge bowl of candy]) , $item[huge bowl of candy]);
for d from 1 to 3
{
	cli_execute("aprilband play quad tom");
	visit_url("main.php");
	run_combat();
}
put_shop( 0 , item_amount($item[spice melange]) , $item[spice melange]);
//so I can easily see when I get one
cli_execute("set customCombatScript=recall");
adv1($location[Shadow Rift (The Misspelled Cemetary)], 1, "");
cli_execute("set customCombatScript=default");
visit_url("runskillz.php?action=Skillz&whichskill=155&quantity=1&pwd=" + my_hash());
//Steely-Eyed Squint
cli_execute("call advautomatisierung.ash rufus");
for d from 1 to 11
{
	visit_url("inv_use.php?whichitem=" + $item[Archaeologist's Spade].to_int());
	visit_url("choice.php?pwd&whichchoice=1596&option=1");
	print("Run " + d);
}
//visit_url("inv_use.php?whichitem=" + $item[Archaeologist's Spade].to_int()); activates the choice adventure
//visit_url("choice.php?pwd&whichchoice=1596&option=3"); skeleton
//visit_url("choice.php?pwd&whichchoice=1596&option=2"); currency
//add club skills, bat wings 1000 mana points heal,... oh, and improve monodent
//if the Cincho pinata skill is no longer available and free rests != 0, then rest (or is there another way to check Cincho?)
//equip Shrunken Head at the beginning of the script in Shadow Rift and then equip another off-hand
if (item_amount($item[mixed berry jelly]) > 0)
{
	chew(1, $item[mixed berry jelly]);
}
while (have_effect($effect[Shadow Affinity]) > 0 && my_adventures() > 0)
{
    if (100.0 * my_hp() / my_maxhp() < 80 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
    {
        use_skill(1, $skill[Cannelloni Cocoon]);
    }
    adv1($location[Shadow Rift (The Misspelled Cemetary)], 1, "");
}
outfit( "Standard" );
cli_execute("autoattack Club 'Em Into Next Week");
if (item_amount($item[mixed berry jelly]) > 0)
{
	chew(1, $item[mixed berry jelly]);
}
visit_url("inv_use.php?whichitem=" + $item[combat lover's locket].to_int());
visit_url("choice.php?whichchoice=1463&pwd&option=1&mid=728");
cli_execute("set customCombatScript=versuch");
cli_execute("autoattack disabled");
adv1($location[Shadow Rift (The Misspelled Cemetary)], 1, "");
cli_execute("set customCombatScript=default");
cli_execute("autoattack BOOM");
if (item_amount($item[mixed berry jelly]) > 0)
{
	chew(1, $item[mixed berry jelly]);
}
visit_url("inv_use.php?whichitem=" + $item[combat lover's locket].to_int());
visit_url("choice.php?whichchoice=1463&pwd&option=1&mid=1639");
cli_execute("set customCombatScript=versuch");
cli_execute("autoattack disabled");
adv1($location[Shadow Rift (The Misspelled Cemetary)], 1, "");
cli_execute("set customCombatScript=default");
cli_execute("set customCombatScript=copy");
visit_url("inv_use.php?whichitem=" + $item[combat lover's locket].to_int());
visit_url("choice.php?whichchoice=1463&pwd&option=1&mid=1568");
//always make sure that the Standard outfit contains Roman Candelabra; otherwise equip it separately, Purple Candle + 5x Create Afterimage
for d from 1 to 6
{
	//this keeps running until there are no Create Afterimage charges left. So it can run more than 6x. Then it stops. Find a solution
	visit_url("main.php");
	run_combat();
}
//cli_execute("set customCombatScript=versuch");
//cli_execute("autoattack disabled"); since monster 1568 (Sloppy Seconds Sundae)'s drops cannot be copied with Envy and Nostalgia, this is disabled until something else is used here
//adv1($location[Shadow Rift (The Misspelled Cemetary)], 1, "");
cli_execute("set customCombatScript=default");
//witchess bishop (1942), witchess knight (1936), Sloppy Seconds Sundae (1568), smoke monster (1639), mutant gila monster (728), triad code wizard (1306), four-shadowed mime
//use mixed berry jelly? Also use it in other places?
//use other monsters here: mutant gila monster, sloppy seconds sundae, sausage goblin?, smoke monster; use Sweat Bullets, Club 'Em Into Next Week for mutant gila monster
put_closet(item_amount($item[possessed sugar cube]), $item[possessed sugar cube]);
put_closet(item_amount($item[transdermal smoke patch]), $item[transdermal smoke patch]);
cli_execute("autoattack disabled");
while (have_skill($skill[Sweat Out Some Booze]) && to_int(get_property("sweat")) >= 25 && my_inebriety() > 0 && c < 2)
{
	use_skill(1, $skill[Sweat Out Some Booze]);
	print("Used Sweat Out Some Booze.");
	c = c + 1;
}
//the while loops seem to cause problems. No idea why. I think I need to add an internal counter or perhaps move this to the advautomatisierung script (see Autumn-aton); test it like this once more first
while (have_skill($skill[Make Sweat-Ade]) && to_int(get_property("sweat")) >= 50)
{
	use_skill($skill[Make Sweat-Ade]);
}
int amount = item_amount($item[Sweat-Ade]);
if (amount > 0)
{
	put_shop(0, amount, $item[Sweat-Ade]);
	print("Processed Sweat-Ade and placed it in the store.");
}
use(1, $item[flagellate flagon]);
use(item_amount($item[Neverending Party favor]), $item[Neverending Party favor]);
put_shop( 0 , item_amount($item[Neverending Party guest pass]) , $item[Neverending Party guest pass]);
equip($item[left shark fin]);
equip($item[wooden lute]);//for + moxie
outfit( "Scorched Skeleton Suit" );
equip($slot[acc1], $item[government-issued necktie]);//+ mysticality
//add equipment here that increases stat gain (works for all food and drinks)
//if in Legacy of Loathing: use Replica Deck of Every Card, Replica God Lobster, and Replica Source Terminal
cli_execute("call advautomatisierung.ash pocket");
eat(1, $item[pirate fork]);
drink(1, $item[everfull glass]);
//eat(1, $item[heck ramen]);
outfit( "Standard" );
cli_execute("cecho green JAN0S done");

//cli_execute("summon demonname");
