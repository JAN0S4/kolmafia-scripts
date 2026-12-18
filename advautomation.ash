print ("'help' for hints on what you can do");
string loc = $location[Shadow Rift];
//string loc = $location[Globe Theatre Backstage];//or whatever you want
print("You have " + item_amount($item[autumn-aton]) + " Autumn-aton");
print("You have " + item_amount($item[shrunken head]) + " Shrunken Head");
void main(string autumnaton)
{
	if(autumnaton == "yes")//keeping it simple XD
	{
		int count = item_amount($item[autumn-aton]);	
		if(count > 0)
		{
			cli_execute("autumnaton send " + loc);
			print ("Dispatched");
		}
	}
	else if(autumnaton == "astral")
	{
		for i from 1 to 5
		{
			int count = item_amount($item[autumn-aton]);	
			if(count > 0)
			{
				cli_execute("autumnaton send " + loc);
				print ("Dispatched");
			}
			use(1, $item[astral mushroom]);
			adventure( 5, $location[An Incredibly Strange Place (Bad Trip)] );
			int sweat = to_int(get_property("sweat"));
			if (sweat >= 50)
			{
				use_skill($skill[Make Sweat-Ade]);
				put_shop( 0, item_amount($item[Sweat-Ade]), $item[Sweat-Ade]);
			}
			else
			{
				print("Not enough sweat!");
			}
			print("Run " + i);
		}
	}
	else if(autumnaton == "skeleton")
	{
		for i from 1 to 5
		{
			int count = item_amount($item[autumn-aton]);	
			if(count > 0)
			{
				cli_execute("autumnaton send " + loc);
				print ("Dispatched");
			}
			adventure( 5, $location[The Skeleton Store] );
			int sweat = to_int(get_property("sweat"));
			if (sweat >= 50)
			{
				use_skill($skill[Make Sweat-Ade]);
				put_shop( 0, item_amount($item[Sweat-Ade]), $item[Sweat-Ade]);
			}
			else
			{
				print("Not enough sweat!");
			}
			print("Run " + i);
		}
	}
	else if(autumnaton == "shadow")
	{
		for i from 1 to 5
		{
			int count = item_amount($item[autumn-aton]);	
			if(count > 0)
			{
				cli_execute("autumnaton send " + loc);
				print ("Dispatched");
			}
			adventure( 5, $location[Shadow Rift (The Misspelled Cemetary)] );
			int sweat = to_int(get_property("sweat"));
			if (sweat >= 50)
			{
				use_skill($skill[Make Sweat-Ade]);
				put_shop( 0, item_amount($item[Sweat-Ade]), $item[Sweat-Ade]);
			}
			else
			{
				print("Not enough sweat!");
			}
			print("Run " + i);
		}
	}
	else if(autumnaton == "rufus")
	{	
		int count = item_amount($item[autumn-aton]);	
		if(count > 0)
		{
			cli_execute("autumnaton send " + loc);
			print ("Dispatched");
		}
		visit_url("inv_use.php?whichitem=11169");
		visit_url("choice.php?pwd&whichchoice=1497&option=2");
		while ( item_amount($item[shadow heart]) == 0 && item_amount($item[shadow snowflake]) == 0 && item_amount($item[shadow lighter]) == 0
		&& item_amount($item[shadow heptahedron]) == 0 && item_amount($item[shadow wave]) == 0 && item_amount($item[shadow bucket]) == 0)
		{
			adv1($location[Shadow Rift (The Misspelled Cemetary)], 1, "");
		}
		visit_url("inv_use.php?whichitem=11169");
		visit_url("choice.php?pwd&whichchoice=1498&option=1");
		set_property("choiceAdventure1500", 3);
		print("Shadow Affinity: " + have_effect($effect[Shadow Affinity]) + " Adventures remaining.", "blue");
		adv1($location[Shadow Rift (The Misspelled Cemetary)], 1, "");
	}
	else if(autumnaton == "nep")
	{
		for i from 1 to 5
		{
			int count = item_amount($item[autumn-aton]);	
			if(count > 0)
			{
				cli_execute("autumnaton send " + loc);
				print ("Dispatched");
			}
			adventure( 5, $location[The Neverending Party] );
			int sweat = to_int(get_property("sweat"));
			if (sweat >= 50)
			{
				use_skill($skill[Make Sweat-Ade]);
				put_shop( 0, item_amount($item[Sweat-Ade]), $item[Sweat-Ade]);
			}
			else
			{
				print("Not enough sweat!");
			}
			print("Run " + i);
		}
	}
	else if (contains_text(autumnaton, "hobo"))
	{
		print("Running Hobopolis", "green");
		string lower = to_lower_case(autumnaton);

		location loca = $location[Hobopolis Town Square];
		string loca_name = "Town Square";
		int runs = 25;

		// Determine number
		matcher m = create_matcher("hobo.*?(\\d+)", lower);
		if (m.find())
		{
			runs = to_int(m.group(1));
		}
	
		// Determine target
		if (contains_text(lower, "ahbg"))
		{
			loca = $location[The Ancient Hobo Burial Ground];
			loca_name = "Ahbg";
		}
		else if (contains_text(lower, "burn"))
		{
			loca = $location[Burnbarrel Blvd.];
			loca_name = "Burn";
		}
		else if (contains_text(lower, "expo"))
		{
			loca = $location[Exposure Esplanade];
			loca_name = "Expo";
		}
		else if (contains_text(lower, "pld"))
		{
			loca = $location[The Purple Light District];
			loca_name = "Pld";
		}
		else if (contains_text(lower, "heap"))
		{
			loca = $location[The Heap];
			loca_name = "Heap";
		}
		else if (contains_text(lower, "sewer"))
		{
			loca = $location[a maze of sewer tunnels];
			loca_name = "Sewer";
		}
		else
		{
			loca = $location[Hobopolis Town Square];
			loca_name = "Town Square";
		}
		print("Location: " + loca_name + " | Runs: " + runs, "blue");

		for i from 1 to runs
		{
			if (item_amount($item[autumn-aton]) > 0)
			{
				cli_execute("autumnaton send " + loc);
				print("Autumn-aton dispatched.", "blue");
			}
			if (100.0 * my_hp() / my_maxhp() < 75 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
			{
				use_skill(1, $skill[Cannelloni Cocoon]);
			}
			adv1(loca, 0, "");
			if (to_int(get_property("sweat")) >= 50)
			{
				use_skill(1, $skill[Make Sweat-Ade]);
				if (item_amount($item[Sweat-Ade]) > 0)
				{
					put_shop(0, item_amount($item[Sweat-Ade]), $item[Sweat-Ade]);
				}
			}
			else
			{
				print("Not enough sweat!", "red");
			}
			print("Run " + i + "/" + runs, "green");
		}
	}
	else if (contains_text(autumnaton, "dread"))
	{
		print("Running Dreadsylvania", "green");
		string lower = to_lower_case(autumnaton);

		location loca = $location[Dreadsylvanian Village];
		string loca_name = "Village";
		int runs = 25;

		// Determine number
		matcher m = create_matcher("dread.*?(\\d+)", lower);
		if (m.find())
		{
			runs = to_int(m.group(1));
		}
	
		// Determine target
		if (contains_text(lower, "woods"))
		{
			loca = $location[Dreadsylvanian Woods];
			loca_name = "Woods";
		}
		else if (contains_text(lower, "castle"))
		{
			loca = $location[Dreadsylvanian Castle];
			loca_name = "Castle";
		}
		else
		{
			loca = $location[Dreadsylvanian Village];
			loca_name = "Village";
		}
		print("Location: " + loca_name + " | Runs: " + runs, "blue");

		for i from 1 to runs
		{
			if (item_amount($item[autumn-aton]) > 0)
			{
				cli_execute("autumnaton send " + loc);
				print("Autumn-aton dispatched.", "blue");
			}
			if (100.0 * my_hp() / my_maxhp() < 75 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
			{
				use_skill(1, $skill[Cannelloni Cocoon]);
			}
			adv1(loca, 0, "");
			if (to_int(get_property("sweat")) >= 50)
			{
				use_skill(1, $skill[Make Sweat-Ade]);
				if (item_amount($item[Sweat-Ade]) > 0)
				{
					put_shop(0, item_amount($item[Sweat-Ade]), $item[Sweat-Ade]);
				}
			}
			else
			{
				print("Not enough sweat!", "red");
			}
			print("Run " + i + "/" + runs, "green");
		}
	}
	else if(autumnaton == "crypt")
	{
		while (
			my_adventures() > 0 &&
			(
				can_adventure($location[The Defiled Nook]) ||
				can_adventure($location[The Defiled Cranny]) ||
				can_adventure($location[The Defiled Alcove]) ||
				can_adventure($location[The Defiled Niche])
			)
		)
		{
			while (100.0 * my_hp() / my_maxhp() < 35 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
			{
				use_skill(1, $skill[Cannelloni Cocoon]);
			}
			if (can_adventure($location[The Defiled Nook]))
			{
				print("The Defiled Nook", "blue");
				adv1($location[The Defiled Nook], 0, "");
				use(item_amount($item[evil eye]), $item[evil eye]);
			}
			while (100.0 * my_hp() / my_maxhp() < 35 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
			{
				use_skill(1, $skill[Cannelloni Cocoon]);
			}
			if (can_adventure($location[The Defiled Cranny]))
			{
				print("The Defiled Cranny", "blue");
				adv1($location[The Defiled Cranny], 0, "");
			}
			while (100.0 * my_hp() / my_maxhp() < 35 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
			{
				use_skill(1, $skill[Cannelloni Cocoon]);
			}
			if (can_adventure($location[The Defiled Alcove]))
			{
				print("The Defiled Alcove", "blue");
				adv1($location[The Defiled Alcove], 0, "");
			}
			while (100.0 * my_hp() / my_maxhp() < 35 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
			{
				use_skill(1, $skill[Cannelloni Cocoon]);
			}
			if (can_adventure($location[The Defiled Niche]))
			{
				print("The Defiled Niche", "blue");
				adv1($location[The Defiled Niche], 0, "");
			}
		}
		if (my_adventures() == 0)
		{
				print("No adventures available.", "red");
		}
	}
	else if(autumnaton == "cyber")
	{
		outfit( "Cyberrealm" );
		use_skill(1, $skill[Cannelloni Cocoon]);
		while (have_effect($effect[Minor Invulnerability]) < 60 && item_amount($item[scroll of minor invulnerability]) > 0)
		{
			use(1, $item[scroll of minor invulnerability]);
		}
		while (can_adventure($location[Cyberzone 1]) || can_adventure($location[Cyberzone 2]) || can_adventure($location[Cyberzone 3]))
		{
			while (100.0 * my_hp() / my_maxhp() < 35 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
			{
				use_skill(1, $skill[Cannelloni Cocoon]);
			}
			if (can_adventure($location[Cyberzone 1]))
			{
				print("Cyberzone 1", "blue");
				adv1($location[Cyberzone 1], 0, "");
			}
			while (100.0 * my_hp() / my_maxhp() < 35 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
			{
				use_skill(1, $skill[Cannelloni Cocoon]);
			}
			if (can_adventure($location[Cyberzone 2]))
			{
				print("Cyberzone 2", "blue");
				adv1($location[Cyberzone 2], 0, "");
			}
			while (100.0 * my_hp() / my_maxhp() < 35 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
			{
				use_skill(1, $skill[Cannelloni Cocoon]);
			}
			if (can_adventure($location[Cyberzone 3]))
			{
				print("Cyberzone 3", "blue");
				adv1($location[Cyberzone 3], 0, "");
			}
		}
		outfit( "Backup" );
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
	}
else if (autumnaton == "crimbo" || contains_text(autumnaton, "crimbo "))
{
    print("Starting gem automation...", "blue");
	// ==================================================
    // ADVENTURE LIMIT
    // ==================================================

    int adventureStart = my_adventures();
    int adventureLimit = adventureStart;

    matcher adventureMatcher = create_matcher(
        "crimbo\\s+(\\d+)",
        autumnaton
    );

    if (adventureMatcher.find())
    {
        adventureLimit = to_int(adventureMatcher.group(1));

        if (adventureLimit > adventureStart)
        {
            adventureLimit = adventureStart;
        }
    }

    print("Available Adventures: " + adventureStart, "blue");
    print("Adventure Limit: " + adventureLimit, "blue");

    // ==================================================
    // 1. LOAD THE COMPLETE MAP
    // ==================================================

    int[int] poiID;
    int[int] poiX;
    int[int] poiY;
    int[int] poiType;
    string[int] poiName;
    boolean[int] poiTried;

    // Store already-used POIs in a map.
    boolean[int] spentMap;

    int poiCount = 0;
    int spentCount = 0;
    int pageCount = 0;
    int since = 0;

    boolean more = true;

    print("Loading the complete Crimbo map...", "blue");

    while (more)
    {
        string page = visit_url(
            "crimbo26.php?action=updates&since=" + since,
            false
        );

        // ----------------------------------------------
        // Read SEQ
        // ----------------------------------------------

        matcher seqMatcher = create_matcher(
            "\"seq\"\\s*:\\s*(\\d+)",
            page
        );

        if (!seqMatcher.find())
        {
            print("No SEQ found. Aborting!", "red");
            abort("Failed to retrieve the Crimbo map.");
        }

        int nextSeq = to_int(seqMatcher.group(1));

        // ----------------------------------------------
        // Read MORE
        // ----------------------------------------------

        matcher moreMatcher = create_matcher(
            "\"more\"\\s*:\\s*(true|false)",
            page
        );

        if (!moreMatcher.find())
        {
            print("No MORE field found. Aborting!", "red");
            abort("Failed to retrieve the Crimbo map.");
        }

        more = (moreMatcher.group(1) == "true");

        // ----------------------------------------------
        // Check whether the sequence is advancing
        // ----------------------------------------------

        if (nextSeq <= since && more)
        {
            print("SEQ is not advancing. Aborting!", "red");
            abort("Crimbo pagination failed.");
        }

        // ----------------------------------------------
        // Read the rooms in this data packet
        // ----------------------------------------------

        matcher poiMatcher = create_matcher(
            "\\[(\\d+),(\\d+),(\\d+),(\\d+),\"([^\"]*)\"",
            page
        );

        int currentPageRooms = 0;

        while (poiMatcher.find())
        {
            int roomID = to_int(poiMatcher.group(1));

            poiID[poiCount] = roomID;
            poiX[poiCount] = (roomID % 1333) - 666;
            poiY[poiCount] = (roomID / 1333) - 666;

            poiType[poiCount] = to_int(poiMatcher.group(4));
            poiName[poiCount] = poiMatcher.group(5);

            poiCount = poiCount + 1;
            currentPageRooms = currentPageRooms + 1;
        }

        // ----------------------------------------------
        // Read already-used rooms
        // ----------------------------------------------

        matcher spentMatcher = create_matcher(
            "\"spent\":\\[([^\\]]*)\\]",
            page
        );

        if (spentMatcher.find())
        {
            string spentText = spentMatcher.group(1);

            matcher spentIDMatcher = create_matcher(
                "(\\d+)",
                spentText
            );

            while (spentIDMatcher.find())
            {
                int spentID = to_int(spentIDMatcher.group(1));

                if (!spentMap[spentID])
                {
                    spentMap[spentID] = true;
                    spentCount = spentCount + 1;
                }
            }
        }

        pageCount = pageCount + 1;

        print(
            "Data packet " + pageCount
            + " | Rooms: " + currentPageRooms
            + " | Total: " + poiCount
            + " | SEQ: " + nextSeq
            + " | MORE: " + more,
            "blue"
        );

        // Prepare the next request.
        since = nextSeq;
    }

    print("--------------------------------", "blue");
    print("All data packets loaded!", "green");
    print("Data packets: " + pageCount, "blue");
    print("Rooms found: " + poiCount, "blue");
    print("Already-used rooms: " + spentCount, "blue");

    if (poiCount == 0)
    {
        print("No POIs found!", "red");
        abort("Aborting.");
    }

    // ==================================================
    // 2. MARK ALREADY-USED POIs
    // ==================================================

    foreach i, id in poiID
    {
        if (spentMap[poiID[i]])
        {
            poiTried[i] = true;
        }
    }

    // ==================================================
    // 3. COUNT GEM POIs
    // ==================================================

    int pileHot = 0;
    int pileCold = 0;
    int pileSleaze = 0;
    int pileSpooky = 0;
    int pileStench = 0;
    int veinCount = 0;

    foreach i, id in poiID
    {
        if (poiType[i] == 7)
        {
            if (poiName[i] == "A Pile of Hot gems")
                pileHot = pileHot + 1;
            else if (poiName[i] == "A Pile of Cold gems")
                pileCold = pileCold + 1;
            else if (poiName[i] == "A Pile of Sleaze gems")
                pileSleaze = pileSleaze + 1;
            else if (poiName[i] == "A Pile of Spooky gems")
                pileSpooky = pileSpooky + 1;
            else if (poiName[i] == "A Pile of Stench gems")
                pileStench = pileStench + 1;
        }

        if (poiType[i] == 3 && poiName[i] == "A Gem Vein")
            veinCount = veinCount + 1;
    }

    print("--------------------------------", "blue");
    print("Elemental gem piles found:", "green");
    print("Hot: " + pileHot, "blue");
    print("Cold: " + pileCold, "blue");
    print("Sleaze: " + pileSleaze, "blue");
    print("Spooky: " + pileSpooky, "blue");
    print("Stench: " + pileStench, "blue");
    print("Normal Gem Veins: " + veinCount, "blue");
    print("--------------------------------", "blue");

    // ==================================================
    // 4. READ GEM INVENTORY
    // ==================================================

    int diamondGems = item_amount($item[Hell diamond]);
    int hotGems = item_amount($item[Hell ruby]);
    int coldGems = item_amount($item[Hell sapphire]);
    int sleazeGems = item_amount($item[Hell amethyst]);
    int spookyGems = item_amount($item[Hell hematite]);
    int stenchGems = item_amount($item[Hell emerald]);

    print("Current gem inventory:", "blue");
    print("Diamond: " + diamondGems, "blue");
    print("Hot: " + hotGems + " | Cold: " + coldGems, "blue");
    print("Sleaze: " + sleazeGems + " | Spooky: " + spookyGems, "blue");
    print("Stench: " + stenchGems, "blue");

    // ==================================================
    // PHASE 1: ELEMENTAL GEM PILES
    // ==================================================

    print("--------------------------------", "blue");
    print("PHASE 1: Inspect elemental gem piles.", "green");

    boolean[int] gemUnavailable;

    int processed = 0;
    int pileHarvested = 0;

    while (
		my_adventures() > 0
		&& (adventureStart - my_adventures()) < adventureLimit
	)
    {
        // ----------------------------------------------
        // Determine the lowest inventory count among the remaining
        // available gem types
        // ----------------------------------------------

        int lowestGems = 0;
        int targetKind = 0;

        if (!gemUnavailable[1])
        {
            lowestGems = hotGems;
            targetKind = 1;
        }

        if (!gemUnavailable[2])
        {
            if (targetKind == 0 || coldGems < lowestGems)
            {
                lowestGems = coldGems;
                targetKind = 2;
            }
        }

        if (!gemUnavailable[3])
        {
            if (targetKind == 0 || sleazeGems < lowestGems)
            {
                lowestGems = sleazeGems;
                targetKind = 3;
            }
        }

        if (!gemUnavailable[4])
        {
            if (targetKind == 0 || spookyGems < lowestGems)
            {
                lowestGems = spookyGems;
                targetKind = 4;
            }
        }

        if (!gemUnavailable[5])
        {
            if (targetKind == 0 || stenchGems < lowestGems)
            {
                lowestGems = stenchGems;
                targetKind = 5;
            }
        }

        if (targetKind == 0)
        {
            print("All five gem types have been checked.", "green");
            break;
        }

        // ----------------------------------------------
        // Determine the target name
        // ----------------------------------------------

        string targetName = "";
        string gemLabel = "";

        if (targetKind == 1)
        {
            targetName = "A Pile of Hot gems";
            gemLabel = "Hot";
        }
        else if (targetKind == 2)
        {
            targetName = "A Pile of Cold gems";
            gemLabel = "Cold";
        }
        else if (targetKind == 3)
        {
            targetName = "A Pile of Sleaze gems";
            gemLabel = "Sleaze";
        }
        else if (targetKind == 4)
        {
            targetName = "A Pile of Spooky gems";
            gemLabel = "Spooky";
        }
        else if (targetKind == 5)
        {
            targetName = "A Pile of Stench gems";
            gemLabel = "Stench";
        }

        print("--------------------------------", "blue");
        print("Lowest inventory: " + gemLabel
            + " (" + lowestGems + ")", "green");

        // ----------------------------------------------
        // Find a matching POI
        // ----------------------------------------------

        int chosenIndex = -1;

        foreach i, id in poiID
        {
            if (!poiTried[i]
                && poiType[i] == 7
                && poiName[i] == targetName
                && chosenIndex == -1)
            {
                chosenIndex = i;
            }
        }

        // No more POIs of this type are available.
        if (chosenIndex == -1)
        {
            print("No more " + gemLabel
                + " gem piles available.", "blue");

            gemUnavailable[targetKind] = true;
            continue;
        }

        // ----------------------------------------------
        // Mark the POI as inspected
        // ----------------------------------------------

        poiTried[chosenIndex] = true;
        processed = processed + 1;

        print("Inspecting " + poiName[chosenIndex]
            + " at " + poiX[chosenIndex] + ","
            + poiY[chosenIndex], "blue");

        string response = visit_url(
            "crimbo26.php?action=poi&pos="
            + poiX[chosenIndex] + ","
            + poiY[chosenIndex] + "&page=1",
            false
        );

        // ----------------------------------------------
        // Check resistance requirements
        // ----------------------------------------------

        boolean canHarvest = true;

        matcher m = create_matcher(
            "requires\\s+([0-9]+)\\s+(cold|hot|sleaze|spooky|stench)\\s+resistance",
            response
        );

        if (m.find())
        {
            int required = to_int(m.group(1));
            string gemElement = m.group(2);
            float current = 0.0;

            if (gemElement == "cold")
                current = numeric_modifier("Cold Resistance");
            else if (gemElement == "hot")
                current = numeric_modifier("Hot Resistance");
            else if (gemElement == "sleaze")
                current = numeric_modifier("Sleaze Resistance");
            else if (gemElement == "spooky")
                current = numeric_modifier("Spooky Resistance");
            else if (gemElement == "stench")
                current = numeric_modifier("Stench Resistance");

            print("Required: " + required + " " + gemElement
                + " | Available: " + current, "blue");

            if (current < required)
            {
                print("Insufficient resistance. Skipping POI.", "red");
                canHarvest = false;
            }
        }
        else
        {
            print("No resistance requirement found.", "blue");
        }

        // ----------------------------------------------
        // Save the inventory count before harvesting
        // ----------------------------------------------

        int beforeGems = 0;

        if (targetKind == 1)
            beforeGems = item_amount($item[Hell ruby]);
        else if (targetKind == 2)
            beforeGems = item_amount($item[Hell sapphire]);
        else if (targetKind == 3)
            beforeGems = item_amount($item[Hell amethyst]);
        else if (targetKind == 4)
            beforeGems = item_amount($item[Hell hematite]);
        else if (targetKind == 5)
            beforeGems = item_amount($item[Hell emerald]);

        // ----------------------------------------------
        // Harvest
        // ----------------------------------------------

        if (canHarvest)
        {
            boolean hasChoice = handling_choice();
            int choiceID = last_choice();

            print("Choice detected: " + hasChoice, "blue");
            print("Choice ID: " + choiceID, "blue");

            if (hasChoice && choiceID == 1652)
            {
                print("Collecting " + gemLabel + " gems...", "green");
                run_choice(1);
            }
            else
            {
                print("No matching gem choice detected!", "red");
                print("Response preview: "
                    + substring(response, 0, 500), "red");
            }
        }

        // ----------------------------------------------
        // Verify the actual harvest
        // ----------------------------------------------

        int afterGems = 0;

        if (targetKind == 1)
            afterGems = item_amount($item[Hell ruby]);
        else if (targetKind == 2)
            afterGems = item_amount($item[Hell sapphire]);
        else if (targetKind == 3)
            afterGems = item_amount($item[Hell amethyst]);
        else if (targetKind == 4)
            afterGems = item_amount($item[Hell hematite]);
        else if (targetKind == 5)
            afterGems = item_amount($item[Hell emerald]);

        if (afterGems > beforeGems)
        {
            pileHarvested = pileHarvested + 1;

            spentMap[poiID[chosenIndex]] = true;

            print("Received: " + (afterGems - beforeGems)
                + " " + gemLabel + " gems!", "green");
        }
        else if (canHarvest)
        {
            print("No gems received!", "red");
        }

        // ----------------------------------------------
        // Update all inventory counts
        // ----------------------------------------------

        diamondGems = item_amount($item[Hell diamond]);
        hotGems = item_amount($item[Hell ruby]);
        coldGems = item_amount($item[Hell sapphire]);
        sleazeGems = item_amount($item[Hell amethyst]);
        spookyGems = item_amount($item[Hell hematite]);
        stenchGems = item_amount($item[Hell emerald]);

        print("Updated inventory:", "blue");
        print("Diamond: " + diamondGems, "blue");
        print("Hot: " + hotGems + " | Cold: " + coldGems, "blue");
        print("Sleaze: " + sleazeGems + " | Spooky: " + spookyGems, "blue");
        print("Stench: " + stenchGems, "blue");

        // ----------------------------------------------
        // Check whether any more POIs of this type
        // are available
        // ----------------------------------------------

        boolean anotherPOI = false;

        foreach i, id in poiID
        {
            if (!poiTried[i]
                && poiType[i] == 7
                && poiName[i] == targetName)
            {
                anotherPOI = true;
            }
        }

        if (!anotherPOI)
        {
            gemUnavailable[targetKind] = true;

            print("All " + gemLabel
                + " gem piles have been checked.", "blue");
        }
    }

    // ==================================================
    // PHASE 2: NORMAL GEM VEINS
    // ==================================================

    print("--------------------------------", "blue");
    print("PHASE 2: Process normal Gem Veins.", "green");

    int veinsProcessed = 0;
    int veinsHarvested = 0;

    // Select the best available pickaxe.
    // Priority: 7-Foot Dwarven mattock, Mer-Kin digpick, Dwarvish War Mattock.
    item previousWeapon = equipped_item($slot[weapon]);
    item previousOffhand = equipped_item($slot[off-hand]);
    item miningPickaxe = $item[none];
    boolean pickaxeEquipped = false;

    // to_item() tolerates spelling variations in the local item database.
    item dwarvenMattock = to_item("7-Foot Dwarven mattock");
    item merkinDigpick = to_item("Mer-kin digpick");
    item warMattock = to_item("Dwarvish War Mattock");

    if (dwarvenMattock != $item[none]
        && (have_equipped(dwarvenMattock) || item_amount(dwarvenMattock) > 0))
        miningPickaxe = dwarvenMattock;
    else if (merkinDigpick != $item[none]
        && (have_equipped(merkinDigpick) || item_amount(merkinDigpick) > 0))
        miningPickaxe = merkinDigpick;
    else if (warMattock != $item[none]
        && (have_equipped(warMattock) || item_amount(warMattock) > 0))
        miningPickaxe = warMattock;

    if (miningPickaxe != $item[none])
    {
        if (have_equipped(miningPickaxe) || equip(miningPickaxe))
        {
            pickaxeEquipped = have_equipped(miningPickaxe);
        }
    }

    if (pickaxeEquipped)
        print("Equipped pickaxe: " + miningPickaxe, "green");
    else
        print("No suitable pickaxe available. Skipping Gem Veins.", "red");

    if (pickaxeEquipped)
    {
        foreach i, id in poiID
        {
		if (
            my_adventures() <= 0
            || (adventureStart - my_adventures()) >= adventureLimit
        )
        {
            print("Adventure limit reached. Stopping Gem Vein processing.", "red");
            break;
        }
        if (!poiTried[i]
            && poiType[i] == 3
            && poiName[i] == "A Gem Vein")
        {
            poiTried[i] = true;
            veinsProcessed = veinsProcessed + 1;

            print("Processing Gem Vein at "
                + poiX[i] + "," + poiY[i], "blue");

            string response = visit_url(
                "crimbo26.php?action=poi&pos="
                + poiX[i] + ","
                + poiY[i] + "&page=1",
                false
            );

            boolean hasChoice = handling_choice();
            int choiceID = last_choice();

            print("Choice detected: " + hasChoice, "blue");
            print("Choice ID: " + choiceID, "blue");

            if (hasChoice && choiceID == 1647)
            {
                int beforeGems = item_amount($item[Hell diamond]);

                run_choice(1);

                int afterGems = item_amount($item[Hell diamond]);

                if (afterGems > beforeGems)
                {
                    veinsHarvested = veinsHarvested + 1;
                    spentMap[poiID[i]] = true;

                    print("Gem Vein looted! Received: "
                        + (afterGems - beforeGems)
                        + " Hell diamonds.", "green");
                }
                else
                {
                    print("Gem Vein processed, but no diamonds were received.",
                        "red");
                }
            }
            else
            {
                print("No matching Gem Vein choice detected!", "red");
                print("Response preview: "
                    + substring(response, 0, 500), "red");
            }

            diamondGems = item_amount($item[Hell diamond]);
        }
        }
    }

    if (pickaxeEquipped)
    {
        equip($slot[weapon], previousWeapon);
        if (previousOffhand != $item[none])
            equip($slot[off-hand], previousOffhand);
        print("Previous equipment restored.", "blue");
    }

    // ==================================================
    // SUMMARY
    // ==================================================

    print("--------------------------------", "blue");
    print("PHASE 2 completed.", "green");

    print("Elemental piles inspected: " + processed, "blue");
    print("Elemental piles successfully harvested: "
        + pileHarvested, "green");

    print("Normal Gem Veins inspected: "
        + veinsProcessed, "blue");

    print("Normal Gem Veins successfully looted: "
        + veinsHarvested, "green");

    print("--------------------------------", "blue");

    diamondGems = item_amount($item[Hell diamond]);
    hotGems = item_amount($item[Hell ruby]);
    coldGems = item_amount($item[Hell sapphire]);
    sleazeGems = item_amount($item[Hell amethyst]);
    spookyGems = item_amount($item[Hell hematite]);
    stenchGems = item_amount($item[Hell emerald]);

    print("Final gem inventory:", "green");
    print("Diamond: " + diamondGems, "blue");
    print("Hot: " + hotGems + " | Cold: " + coldGems, "blue");
    print("Sleaze: " + sleazeGems + " | Spooky: " + spookyGems, "blue");
    print("Stench: " + stenchGems, "blue");
	
	int adventuresUsed = adventureStart - my_adventures();

    print("--------------------------------", "blue");
    print("Adventures used: " + adventuresUsed, "green");
    print("Adventures remaining: " + my_adventures(), "blue");

    if (my_adventures() <= 0)
    {
        print("No Adventures remaining. Automation stopped.", "red");
    }
    else if (adventuresUsed >= adventureLimit)
    {
        print("Adventure limit reached.", "green");
    }

    print("Gem automation completed!", "green");
}

else if (autumnaton == "crimbogem" || contains_text(autumnaton, "crimbogem "))
{
    print("Starting gem automation...", "blue");
	// ==================================================
    // ADVENTURE LIMIT
    // ==================================================

    int adventureStart = my_adventures();
    int adventureLimit = adventureStart;

    boolean diamondOnlyMode = false;
    int selectedGemKind = 0;
    string selectedGemLabel = "";

    matcher gemModeMatcher = create_matcher(
        "^crimbogem\\s+(hot|cold|sleaze|spooky|stench|none)\\s+(\\d+)$",
        autumnaton
    );

    if (!gemModeMatcher.find())
    {
        print("Invalid command. Use: crimbogem <hot|cold|sleaze|spooky|stench|none> <adventures>", "red");
        abort("Invalid crimbogem command.");
    }

    string selectedGem = gemModeMatcher.group(1);
    adventureLimit = to_int(gemModeMatcher.group(2));

    if (selectedGem == "hot")
    {
        selectedGemKind = 1;
        selectedGemLabel = "Hot";
    }
    else if (selectedGem == "cold")
    {
        selectedGemKind = 2;
        selectedGemLabel = "Cold";
    }
    else if (selectedGem == "sleaze")
    {
        selectedGemKind = 3;
        selectedGemLabel = "Sleaze";
    }
    else if (selectedGem == "spooky")
    {
        selectedGemKind = 4;
        selectedGemLabel = "Spooky";
    }
    else if (selectedGem == "stench")
    {
        selectedGemKind = 5;
        selectedGemLabel = "Stench";
    }
    else if (selectedGem == "none")
    {
        diamondOnlyMode = true;
        selectedGemLabel = "Diamond";
    }

    if (adventureLimit > adventureStart)
    {
        adventureLimit = adventureStart;
    }

    if (diamondOnlyMode)
        print("Mode: Diamond Gem Veins only", "green");
    else
        print("Mode: Single Gem Type", "green");

    print("Target: " + selectedGemLabel + " gems", "blue");
    print("Available Adventures: " + adventureStart, "blue");
    print("Adventure Limit: " + adventureLimit, "blue");

    // ==================================================
    // 1. LOAD THE COMPLETE MAP
    // ==================================================

    int[int] poiID;
    int[int] poiX;
    int[int] poiY;
    int[int] poiType;
    string[int] poiName;
    boolean[int] poiTried;

    // Store already-used POIs in a map.
    boolean[int] spentMap;

    int poiCount = 0;
    int spentCount = 0;
    int pageCount = 0;
    int since = 0;

    boolean more = true;

    print("Loading the complete Crimbo map...", "blue");

    while (more)
    {
        string page = visit_url(
            "crimbo26.php?action=updates&since=" + since,
            false
        );

        // ----------------------------------------------
        // Read SEQ
        // ----------------------------------------------

        matcher seqMatcher = create_matcher(
            "\"seq\"\\s*:\\s*(\\d+)",
            page
        );

        if (!seqMatcher.find())
        {
            print("No SEQ found. Aborting!", "red");
            abort("Failed to retrieve the Crimbo map.");
        }

        int nextSeq = to_int(seqMatcher.group(1));

        // ----------------------------------------------
        // Read MORE
        // ----------------------------------------------

        matcher moreMatcher = create_matcher(
            "\"more\"\\s*:\\s*(true|false)",
            page
        );

        if (!moreMatcher.find())
        {
            print("No MORE field found. Aborting!", "red");
            abort("Failed to retrieve the Crimbo map.");
        }

        more = (moreMatcher.group(1) == "true");

        // ----------------------------------------------
        // Check whether the sequence is advancing
        // ----------------------------------------------

        if (nextSeq <= since && more)
        {
            print("SEQ is not advancing. Aborting!", "red");
            abort("Crimbo pagination failed.");
        }

        // ----------------------------------------------
        // Read the rooms in this data packet
        // ----------------------------------------------

        matcher poiMatcher = create_matcher(
            "\\[(\\d+),(\\d+),(\\d+),(\\d+),\"([^\"]*)\"",
            page
        );

        int currentPageRooms = 0;

        while (poiMatcher.find())
        {
            int roomID = to_int(poiMatcher.group(1));

            poiID[poiCount] = roomID;
            poiX[poiCount] = (roomID % 1333) - 666;
            poiY[poiCount] = (roomID / 1333) - 666;

            poiType[poiCount] = to_int(poiMatcher.group(4));
            poiName[poiCount] = poiMatcher.group(5);

            poiCount = poiCount + 1;
            currentPageRooms = currentPageRooms + 1;
        }

        // ----------------------------------------------
        // Read already-used rooms
        // ----------------------------------------------

        matcher spentMatcher = create_matcher(
            "\"spent\":\\[([^\\]]*)\\]",
            page
        );

        if (spentMatcher.find())
        {
            string spentText = spentMatcher.group(1);

            matcher spentIDMatcher = create_matcher(
                "(\\d+)",
                spentText
            );

            while (spentIDMatcher.find())
            {
                int spentID = to_int(spentIDMatcher.group(1));

                if (!spentMap[spentID])
                {
                    spentMap[spentID] = true;
                    spentCount = spentCount + 1;
                }
            }
        }

        pageCount = pageCount + 1;

        print(
            "Data packet " + pageCount
            + " | Rooms: " + currentPageRooms
            + " | Total: " + poiCount
            + " | SEQ: " + nextSeq
            + " | MORE: " + more,
            "blue"
        );

        // Prepare the next request.
        since = nextSeq;
    }

    print("--------------------------------", "blue");
    print("All data packets loaded!", "green");
    print("Data packets: " + pageCount, "blue");
    print("Rooms found: " + poiCount, "blue");
    print("Already-used rooms: " + spentCount, "blue");

    if (poiCount == 0)
    {
        print("No POIs found!", "red");
        abort("Aborting.");
    }

    // ==================================================
    // 2. MARK ALREADY-USED POIs
    // ==================================================

    foreach i, id in poiID
    {
        if (spentMap[poiID[i]])
        {
            poiTried[i] = true;
        }
    }

    // ==================================================
    // 3. COUNT GEM POIs
    // ==================================================

    int pileHot = 0;
    int pileCold = 0;
    int pileSleaze = 0;
    int pileSpooky = 0;
    int pileStench = 0;
    int veinCount = 0;

    foreach i, id in poiID
    {
        if (poiType[i] == 7)
        {
            if (poiName[i] == "A Pile of Hot gems")
                pileHot = pileHot + 1;
            else if (poiName[i] == "A Pile of Cold gems")
                pileCold = pileCold + 1;
            else if (poiName[i] == "A Pile of Sleaze gems")
                pileSleaze = pileSleaze + 1;
            else if (poiName[i] == "A Pile of Spooky gems")
                pileSpooky = pileSpooky + 1;
            else if (poiName[i] == "A Pile of Stench gems")
                pileStench = pileStench + 1;
        }

        if (poiType[i] == 3 && poiName[i] == "A Gem Vein")
            veinCount = veinCount + 1;
    }

    print("--------------------------------", "blue");
    print("Elemental gem piles found:", "green");
    print("Hot: " + pileHot, "blue");
    print("Cold: " + pileCold, "blue");
    print("Sleaze: " + pileSleaze, "blue");
    print("Spooky: " + pileSpooky, "blue");
    print("Stench: " + pileStench, "blue");
    print("Normal Gem Veins: " + veinCount, "blue");
    print("--------------------------------", "blue");

    // ==================================================
    // 4. READ GEM INVENTORY
    // ==================================================

    int diamondGems = item_amount($item[Hell diamond]);
    int hotGems = item_amount($item[Hell ruby]);
    int coldGems = item_amount($item[Hell sapphire]);
    int sleazeGems = item_amount($item[Hell amethyst]);
    int spookyGems = item_amount($item[Hell hematite]);
    int stenchGems = item_amount($item[Hell emerald]);

    print("Current gem inventory:", "blue");
    print("Diamond: " + diamondGems, "blue");
    print("Hot: " + hotGems + " | Cold: " + coldGems, "blue");
    print("Sleaze: " + sleazeGems + " | Spooky: " + spookyGems, "blue");
    print("Stench: " + stenchGems, "blue");

    // ==================================================
    // PHASE 1: ELEMENTAL GEM PILES
    // ==================================================

    print("--------------------------------", "blue");
    print("PHASE 1: Inspect elemental gem piles.", "green");

    boolean[int] gemUnavailable;

    int processed = 0;
    int pileHarvested = 0;

    while (
        !diamondOnlyMode
        && my_adventures() > 0
        && (adventureStart - my_adventures()) < adventureLimit
    )
    {
        // ----------------------------------------------
        // Determine the lowest inventory count among the remaining
        // available gem types
        // ----------------------------------------------

        int lowestGems = 0;
        int targetKind = selectedGemKind;

        // Only select the gem type specified in the command.
        if (targetKind == 1)
            lowestGems = hotGems;
        else if (targetKind == 2)
            lowestGems = coldGems;
        else if (targetKind == 3)
            lowestGems = sleazeGems;
        else if (targetKind == 4)
            lowestGems = spookyGems;
        else if (targetKind == 5)
            lowestGems = stenchGems;

        if (targetKind == 0 || gemUnavailable[targetKind])
        {
            print("No more " + selectedGemLabel + " Gem Piles available.", "green");
            break;
        }

        // ----------------------------------------------
        // Determine the target name
        // ----------------------------------------------

        string targetName = "";
        string gemLabel = "";

        if (targetKind == 1)
        {
            targetName = "A Pile of Hot gems";
            gemLabel = "Hot";
        }
        else if (targetKind == 2)
        {
            targetName = "A Pile of Cold gems";
            gemLabel = "Cold";
        }
        else if (targetKind == 3)
        {
            targetName = "A Pile of Sleaze gems";
            gemLabel = "Sleaze";
        }
        else if (targetKind == 4)
        {
            targetName = "A Pile of Spooky gems";
            gemLabel = "Spooky";
        }
        else if (targetKind == 5)
        {
            targetName = "A Pile of Stench gems";
            gemLabel = "Stench";
        }

        print("--------------------------------", "blue");
        print("Lowest inventory: " + gemLabel
            + " (" + lowestGems + ")", "green");

        // ----------------------------------------------
        // Find a matching POI
        // ----------------------------------------------

        int chosenIndex = -1;

        foreach i, id in poiID
        {
            if (!poiTried[i]
                && poiType[i] == 7
                && poiName[i] == targetName
                && chosenIndex == -1)
            {
                chosenIndex = i;
            }
        }

        // No more POIs of this type are available.
        if (chosenIndex == -1)
        {
            print("No more " + gemLabel
                + " gem piles available.", "blue");

            gemUnavailable[targetKind] = true;
            break;
        }

        // ----------------------------------------------
        // Mark the POI as inspected
        // ----------------------------------------------

        poiTried[chosenIndex] = true;
        processed = processed + 1;

        print("Inspecting " + poiName[chosenIndex]
            + " at " + poiX[chosenIndex] + ","
            + poiY[chosenIndex], "blue");

        string response = visit_url(
            "crimbo26.php?action=poi&pos="
            + poiX[chosenIndex] + ","
            + poiY[chosenIndex] + "&page=1",
            false
        );

        // ----------------------------------------------
        // Check resistance requirements
        // ----------------------------------------------

        boolean canHarvest = true;

        matcher m = create_matcher(
            "requires\\s+([0-9]+)\\s+(cold|hot|sleaze|spooky|stench)\\s+resistance",
            response
        );

        if (m.find())
        {
            int required = to_int(m.group(1));
            string gemElement = m.group(2);
            float current = 0.0;

            if (gemElement == "cold")
                current = numeric_modifier("Cold Resistance");
            else if (gemElement == "hot")
                current = numeric_modifier("Hot Resistance");
            else if (gemElement == "sleaze")
                current = numeric_modifier("Sleaze Resistance");
            else if (gemElement == "spooky")
                current = numeric_modifier("Spooky Resistance");
            else if (gemElement == "stench")
                current = numeric_modifier("Stench Resistance");

            print("Required: " + required + " " + gemElement
                + " | Available: " + current, "blue");

            if (current < required)
            {
                print("Insufficient resistance. Skipping POI.", "red");
                canHarvest = false;
            }
        }
        else
        {
            print("No resistance requirement found.", "blue");
        }

        // ----------------------------------------------
        // Save the inventory count before harvesting
        // ----------------------------------------------

        int beforeGems = 0;

        if (targetKind == 1)
            beforeGems = item_amount($item[Hell ruby]);
        else if (targetKind == 2)
            beforeGems = item_amount($item[Hell sapphire]);
        else if (targetKind == 3)
            beforeGems = item_amount($item[Hell amethyst]);
        else if (targetKind == 4)
            beforeGems = item_amount($item[Hell hematite]);
        else if (targetKind == 5)
            beforeGems = item_amount($item[Hell emerald]);

        // ----------------------------------------------
        // Harvest
        // ----------------------------------------------

        if (canHarvest)
        {
            boolean hasChoice = handling_choice();
            int choiceID = last_choice();

            print("Choice detected: " + hasChoice, "blue");
            print("Choice ID: " + choiceID, "blue");

            if (hasChoice && choiceID == 1652)
            {
                print("Collecting " + gemLabel + " gems...", "green");
                run_choice(1);
            }
            else
            {
                print("No matching gem choice detected!", "red");
                print("Response preview: "
                    + substring(response, 0, 500), "red");
            }
        }

        // ----------------------------------------------
        // Verify the actual harvest
        // ----------------------------------------------

        int afterGems = 0;

        if (targetKind == 1)
            afterGems = item_amount($item[Hell ruby]);
        else if (targetKind == 2)
            afterGems = item_amount($item[Hell sapphire]);
        else if (targetKind == 3)
            afterGems = item_amount($item[Hell amethyst]);
        else if (targetKind == 4)
            afterGems = item_amount($item[Hell hematite]);
        else if (targetKind == 5)
            afterGems = item_amount($item[Hell emerald]);

        if (afterGems > beforeGems)
        {
            pileHarvested = pileHarvested + 1;

            spentMap[poiID[chosenIndex]] = true;

            print("Received: " + (afterGems - beforeGems)
                + " " + gemLabel + " gems!", "green");
        }
        else if (canHarvest)
        {
            print("No gems received!", "red");
        }

        // ----------------------------------------------
        // Update all inventory counts
        // ----------------------------------------------

        diamondGems = item_amount($item[Hell diamond]);
        hotGems = item_amount($item[Hell ruby]);
        coldGems = item_amount($item[Hell sapphire]);
        sleazeGems = item_amount($item[Hell amethyst]);
        spookyGems = item_amount($item[Hell hematite]);
        stenchGems = item_amount($item[Hell emerald]);

        print("Updated inventory:", "blue");
        print("Diamond: " + diamondGems, "blue");
        print("Hot: " + hotGems + " | Cold: " + coldGems, "blue");
        print("Sleaze: " + sleazeGems + " | Spooky: " + spookyGems, "blue");
        print("Stench: " + stenchGems, "blue");

        // ----------------------------------------------
        // Check whether any more POIs of this type
        // are available
        // ----------------------------------------------

        boolean anotherPOI = false;

        foreach i, id in poiID
        {
            if (!poiTried[i]
                && poiType[i] == 7
                && poiName[i] == targetName)
            {
                anotherPOI = true;
            }
        }

        if (!anotherPOI)
        {
            gemUnavailable[targetKind] = true;

            print("All " + gemLabel
                + " gem piles have been checked.", "blue");
        }
    }

    // ==================================================
    // PHASE 2: DIAMOND GEM VEINS (only in `none` mode)
    // ==================================================

    int veinsProcessed = 0;
    int veinsHarvested = 0;

    if (diamondOnlyMode)
    {
        print("PHASE 2: Farm normal Gem Veins only.", "green");

        item previousWeapon = equipped_item($slot[weapon]);
        item previousOffhand = equipped_item($slot[off-hand]);
        item miningPickaxe = $item[none];
        boolean pickaxeEquipped = false;

        // to_item() tolerates spelling variations in the local item database.
        item dwarvenMattock = to_item("7-Foot Dwarven mattock");
        item merkinDigpick = to_item("Mer-kin digpick");
        item warMattock = to_item("Dwarvish War Mattock");

        if (dwarvenMattock != $item[none]
            && (have_equipped(dwarvenMattock) || item_amount(dwarvenMattock) > 0))
            miningPickaxe = dwarvenMattock;
        else if (merkinDigpick != $item[none]
            && (have_equipped(merkinDigpick) || item_amount(merkinDigpick) > 0))
            miningPickaxe = merkinDigpick;
        else if (warMattock != $item[none]
            && (have_equipped(warMattock) || item_amount(warMattock) > 0))
            miningPickaxe = warMattock;

        if (miningPickaxe != $item[none])
        {
            if (have_equipped(miningPickaxe) || equip(miningPickaxe))
                pickaxeEquipped = have_equipped(miningPickaxe);
        }

        if (pickaxeEquipped)
        {
            print("Equipped pickaxe: " + miningPickaxe, "green");

            foreach i, id in poiID
            {
                if (
                    my_adventures() <= 0
                    || (adventureStart - my_adventures()) >= adventureLimit
                )
                {
                    print("Adventure limit reached. Stopping diamond mining.", "red");
                    break;
                }

                if (!poiTried[i]
                    && poiType[i] == 3
                    && poiName[i] == "A Gem Vein")
                {
                    poiTried[i] = true;
                    veinsProcessed = veinsProcessed + 1;

                    print("Processing Gem Vein at "
                        + poiX[i] + "," + poiY[i], "blue");

                    string response = visit_url(
                        "crimbo26.php?action=poi&pos="
                        + poiX[i] + ","
                        + poiY[i] + "&page=1",
                        false
                    );

                    boolean hasChoice = handling_choice();
                    int choiceID = last_choice();

                    print("Choice detected: " + hasChoice, "blue");
                    print("Choice ID: " + choiceID, "blue");

                    if (hasChoice && choiceID == 1647)
                    {
                        int beforeGems = item_amount($item[Hell diamond]);
                        run_choice(1);
                        int afterGems = item_amount($item[Hell diamond]);

                        if (afterGems > beforeGems)
                        {
                            veinsHarvested = veinsHarvested + 1;
                            spentMap[poiID[i]] = true;
                            print("Gem Vein looted! Received: "
                                + (afterGems - beforeGems)
                                + " Hell diamonds.", "green");
                        }
                        else
                        {
                            print("Gem Vein processed, but no diamonds were received.", "red");
                        }
                    }
                    else
                    {
                        print("No matching Gem Vein choice detected!", "red");
                        print("Response preview: "
                            + substring(response, 0, 500), "red");
                    }

                    diamondGems = item_amount($item[Hell diamond]);
                }
            }

            equip($slot[weapon], previousWeapon);
            if (previousOffhand != $item[none])
                equip($slot[off-hand], previousOffhand);
            print("Previous equipment restored.", "blue");
        }
        else
        {
            print("No suitable pickaxe in inventory. Aborting diamond farming.", "red");
        }
    }
    else
    {
        print("Normal Gem Veins are skipped in this elemental gem mode.", "blue");
    }

    // ==================================================
    // SUMMARY
    // ==================================================

    print("--------------------------------", "blue");
    print("PHASE 2 completed.", "green");

    print("Elemental piles inspected: " + processed, "blue");
    print("Elemental piles successfully harvested: "
        + pileHarvested, "green");

    print("Normal Gem Veins inspected: "
        + veinsProcessed, "blue");

    print("Normal Gem Veins successfully looted: "
        + veinsHarvested, "green");

    print("--------------------------------", "blue");

    diamondGems = item_amount($item[Hell diamond]);
    hotGems = item_amount($item[Hell ruby]);
    coldGems = item_amount($item[Hell sapphire]);
    sleazeGems = item_amount($item[Hell amethyst]);
    spookyGems = item_amount($item[Hell hematite]);
    stenchGems = item_amount($item[Hell emerald]);

    print("Final gem inventory:", "green");
    print("Diamond: " + diamondGems, "blue");
    print("Hot: " + hotGems + " | Cold: " + coldGems, "blue");
    print("Sleaze: " + sleazeGems + " | Spooky: " + spookyGems, "blue");
    print("Stench: " + stenchGems, "blue");
	
	int adventuresUsed = adventureStart - my_adventures();

    print("--------------------------------", "blue");
    print("Adventures used: " + adventuresUsed, "green");
    print("Adventures remaining: " + my_adventures(), "blue");

    if (my_adventures() <= 0)
    {
        print("No Adventures remaining. Automation stopped.", "red");
    }
    else if (adventuresUsed >= adventureLimit)
    {
        print("Adventure limit reached.", "green");
    }

    print("Single-gem automation completed.", "green");
}
	else if (contains_text(autumnaton, "go "))
	{
		string lower = autumnaton;
		matcher m = create_matcher("^go\\s+(.+)\\s+(\\d+)$", lower);
		if (!m.find())
		{
			print("Syntax: go <location> <turns>", "red");
			return;
		}
		string loca_name = m.group(1);
		int turns = to_int(m.group(2));
		location loca = to_location(loca_name);
		if (loca == $location[none])
		{
			print("Unknown location: " + loca_name, "red");
			return;
		}
		
		print("Location: " + loca + " (" + turns + " turns)", "blue");
		for i from 1 to turns
		{
			int count = item_amount($item[autumn-aton]);	
			if(count > 0)
			{
				cli_execute("autumnaton send " + loc);
				print ("Dispatched");
			}
			print("Run " + i);
			adv1(loca, 0, "");
			while (100.0 * my_hp() / my_maxhp() < 85 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
			{
				use_skill(1, $skill[Cannelloni Cocoon]);
			}
			if (to_int(get_property("sweat")) >= 50)
			{
				use_skill(1, $skill[Make Sweat-Ade]);
				if (item_amount($item[Sweat-Ade]) > 0)
				{
					put_shop(0, item_amount($item[Sweat-Ade]), $item[Sweat-Ade]);
				}
			}
		}
	}
	else if(autumnaton == "all")
	{
		int adv = ceil(my_adventures() / 5.0);
		for i from 1 to adv
		{
			int count = item_amount($item[autumn-aton]);	
			if(count > 0)
			{
				cli_execute("autumnaton send " + loc);
				print ("Dispatched");
			}
			use(1, $item[astral mushroom]);
			adventure( 5, $location[An Incredibly Strange Place (Bad Trip)] );
			//adventure( 5, $location[Dreadsylvanian Village] );
			//adjust location here if necessary
			print("Run " + i);
			int sweat = to_int(get_property("sweat"));
			if (sweat >= 50)
			{
				use_skill($skill[Make Sweat-Ade]);
				put_shop( 0, item_amount($item[Sweat-Ade]), $item[Sweat-Ade]);
			}
			else
			{
				print("Not enough sweat!");
			}
		}
	}
	else if(autumnaton == "test")//I usually use that for quick tests
	{
		print ("Testing");
		use(5, $item[Xiblaxian holo-training simcode]);
		

	
		
		//visit_url("place.php?whichplace=monorail");
		//visit_url("choice.php?whichchoice=1308&option=7");
		//visit_url("place.php?whichplace=monorail");
		//visit_url("choice.php?whichchoice=1308&option=1");
		//visit_url("place.php?whichplace=monorail");
		//visit_url("choice.php?whichchoice=1308&option=8");
		
		// Pick up muffin
		// Take muffin

		// Eat muffin (if available)
		//if (item_amount($item[bran muffin]) > 0) {
		//	eat(1, $item[bran muffin]);
		//}

		// Return muffin tin
		//if (item_amount($item[muffin tin]) > 0) {
		//	visit_url("choice.php?whichchoice=1308&option=2");
		//}
	}
	else if (autumnaton == "pocket")
	{
		if (item_amount($item[Cargo Cultist Shorts]) <= 0)
		{
			print("No Cargo Cultist Shorts available.", "red");
		}
		else if (get_property("_cargoPocketEmptied").to_boolean())
		{
			print("A Cargo Pocket has already been opened today.", "red");
		}
		else
		{
			int[int] preferred_pockets;
			preferred_pockets[0] = 660;
			preferred_pockets[1] = 600;
			preferred_pockets[2] = 524;
			preferred_pockets[3] = 517;
			preferred_pockets[4] = 590;
			preferred_pockets[5] = 46;
			preferred_pockets[6] = 105;
			preferred_pockets[7] = 275;
			preferred_pockets[8] = 567;
			preferred_pockets[9] = 651;
			preferred_pockets[10] = 111;
			preferred_pockets[11] = 537;
			preferred_pockets[12] = 88;
			preferred_pockets[13] = 4;
			preferred_pockets[14] = 523;
			preferred_pockets[15] = 506;
			preferred_pockets[16] = 197;
			preferred_pockets[17] = 322;
			preferred_pockets[18] = 409;
			preferred_pockets[19] = 642;
			preferred_pockets[20] = 121;
			preferred_pockets[21] = 533;
			preferred_pockets[22] = 587;
			preferred_pockets[23] = 653;

			boolean[int] picked = picked_pockets();
			boolean opened = false;

			for i from 0 to 23
			{
				int pocket = preferred_pockets[i];
				if (!picked[pocket])
				{
					print("Opening Cargo Cultist Pocket " + pocket, "blue");
					if (pick_pocket(pocket))
					{
						print("Pocket " + pocket + " geöffnet.", "green");
						opened = true;
						break;
					}
				}
			}
			if (!opened)
			{
				print("None of the preferred pockets are available.", "red");
			}
		}
	}
	else if (autumnaton == "mine")
	{
		if (!can_adventure($location[Itznotyerzitz Mine]))
		{
			print("Itznotyerzitz Mine is unavailable.", "red");
			return;
		}
		cli_execute("outfit save Backup");
		outfit("Mining Gear");
		equip($slot[acc1], $item[Xiblaxian holo-wrist-puter]);
		//add healing when HP = 0
		string mine = visit_url("mining.php?mine=1");
		string mining_action_mine1(string mine)
		{
			while (my_hp() == 0 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
			{
				use_skill(1, $skill[Cannelloni Cocoon]);
			}
			if (!contains_text(mine, "Itznotyerzitz Mine"))
			{
				abort("Unable to mine");
			}

			// Gold already found -> open a new mine
			if (contains_text(get_property("mineLayout1"), "goldnugget.gif"))
			{
				//debug("Already found gold, moving to next mine");
				return visit_url("mining.php?mine=1&reset=1&pwd");
			}

			// Search row 6
			for col from 1 to 6
			{
				if (contains_text(mine, "Promising Chunk of Wall (" + col + ",6)"))
				{
					//debug("Mining (" + col + ",6)");
					return visit_url("mining.php?mine=1&which=" + (48 + col) + "&pwd");
				}
			}

			// Search row 5
			for col from 1 to 6
			{
				if (contains_text(mine, "Promising Chunk of Wall (" + col + ",5)"))
				{
					//debug("Mining (" + col + ",5)");
					return visit_url("mining.php?mine=1&which=" + (40 + col) + "&pwd");
				}
			}

			// First hit to reveal the layout
			if (get_property("mineLayout1") == "" && contains_text(mine, "Rocky Wall (2,6)"))
			{
				//debug("Digging initial square");
				return visit_url("mining.php?mine=1&which=50&pwd");
			}

			// Nothing interesting found -> reset mine
			//debug("Resetting mine");
			return visit_url("mining.php?mine=1&reset=1&pwd");
		}

		while (have_effect($effect[Loded]) > 0 && can_adventure($location[Itznotyerzitz Mine]))
		{
			print("Loded: " + have_effect($effect[Loded]) + " adventures remaining.", "blue");
			//does the healing function need to be added here? test
			//save backup, equip mining gear + Xiblaxian wrist puter, mine, equip backup, should work this way, test
			mine = mining_action_mine1(mine);
		}

		print("Finished mining.", "green");
		while (100.0 * my_hp() / my_maxhp() < 90 && my_mp() >= mp_cost($skill[Cannelloni Cocoon]))
		{
			use_skill(1, $skill[Cannelloni Cocoon]);
		}
		outfit("Backup");
	}
	else if (contains_text(autumnaton, "mimic"))//work in progress. I'll eventually add another filter that uses the monster id and fights that monster if I have an egg with it.
	//also use this in other places; one keyword triggers the function, another word or a number triggers a specific action. e.g. paw stick or paw brick, yes shadow, yes nep (for automnaton), possibly make it like "radio"
	{
		print ("chest mimic egg");
		cli_execute("autoattack Lunging Thrust-Smack");	
		// Default: 1 egg
		int eier = 1;
		// If the string contains a number, use it.
		// Examples:
		// "mimic"   -> eier = 1
		// "mimic 3" -> eier = 3
		matcher m = create_matcher("mimic\\s+(\\d+)", autumnaton);
		if (m.find()) {
			eier = to_int(m.group(1));
		}	
		// Do not use more eggs than available
		//eier = min(eier, item_amount($item[mimic egg]));
		//this seems to be broken; if too many eggs are entered, the excess eggs are simply ignored. So it is okay.
		
		for i from 1 to eier
		{
			print("Ei Nr. " + i, "green");
			visit_url("inv_use.php?whichitem=" + $item[mimic egg].to_int());
			visit_url("choice.php?whichchoice=1516&option=1&mid=1640");//currently requires to be manually set to the monster you want to fight. (here 1640)
			//728 (mutant gila monster), 1568 (sloppy seconds sundae), 1639 (smoke monster), 1640 (mercenary of fortune), 1306 (triad code wizard), [2427 (crimbuccaneer fruit plunderer) bis ich das item habe]
		}
		cli_execute("autoattack disabled");
	}
	else if (contains_text(autumnaton, "plan"))
	{
		print ("crafting plans");
		int plans = 1;
		matcher m = create_matcher("plan\\s+(\\d+)", autumnaton);
		if (m.find()) {
			plans = to_int(m.group(1));
		}
		for i from 1 to plans
		{
			print("Crafting Plan Nr. " + i, "green");
			use(1, $item[crafting plans]);
		}
	}
	else if (contains_text(autumnaton, "psa"))
	{
		string text1 = "If you want a daily item from the coinstore, write a kmail to JAN0S4. 2 of the same or 3 different items per day. 400 meat per coin. Soybeans excluded.";
		string text1a = "If you want a daily item from the coinstore, write a kmail to JAN0S4. Limited time only: you can choose one free item per day. Soybeans excluded.";
		string text2 = "In addition I'll offer to autosell stuff for you with the new pants. You'll get +4.5%. I'll keep 0.5%.";
		string text3 = "https://wiki.kingdomofloathing.com/Spend_your_Interesting_Coins";
		cli_execute("/clan " + text1a);
		cli_execute("/clan " + text2);
		cli_execute("/clan " + text3);
		print("Advertisement sent.");
	}
	else if (contains_text(autumnaton, "cup"))
	{
		int jewels = get_property("_cupOf13sJewels").to_int();
		{//by the way: "mine" uses ONLY Itznotyerzitz Mine, fix this
			print("Maximum: " + jewels + " adventures available.", "blue");//add below how long each effect lasts (when used once), and adventures per item; below that print a list with the number of items, e.g. eXpand: 5,..
			print("legendary noodles: +50% item; big stirring stick: +50% item; clown whip: +5 cold resistance; asbestos meat stack: +100% meat; dripping meat crossbow: +5 famxp; eXpand: +5 famweight; pristine fish scale: 4 advs; bat hat: 5 advs; angry agate: 3 advs", "blue");
			string lower = to_lower_case(autumnaton);

			matcher m = create_matcher("cup\\s+(\\S+)(?:\\s+(\\S+))?(?:\\s+(\\S+))?", lower);

			if (m.find())
			{
				string arg1 = m.group(1);
				string arg2 = m.group(2);
				string arg3 = m.group(3);
				
				 // -------------------------------------------------
				// ONE ARGUMENT:
				// cup meat
				// becomes cup meat meat meat
				// -------------------------------------------------
				if (arg2 == "")
				{
					arg2 = arg1;
					arg3 = arg1;
				}				
				// -------------------------------------------------
				// TWO ARGUMENTS:
				// cup meat item
				// becomes cup meat item meat
				// -------------------------------------------------
				else if (arg3 == "")
				{
					arg3 = arg1;
				}
				// -------------------------------------------------
				// SPECIAL CASE: NUMBER
				// cup 12
				// cup 13
				// -------------------------------------------------
				if (arg1 == "12" || arg1 == "13")
				{
					if (jewels < 12)
					{
						print("Not enough Cup of 13 Jewels available. You have " + jewels + ", but need at least 12.", "red");
					}
					else
					{
						int requested = to_int(arg1);
						// If 13 was requested but only 12 are available,
						// automatically use the 12 combination instead.
						if (requested > jewels)
						{
							requested = jewels;
						}
						item item1 = $item[none];
						item item2 = $item[none];
						item item3 = $item[none];
						if (requested == 12)
						{
							// cup 12 = clown whip / clown whip / clown whip
							item1 = $item[clown whip];
							item2 = $item[clown whip];
							item3 = $item[clown whip];
						}
						else if (requested == 13)
						{
							// cup 13 = bat hat / bat hat / angry agate
							item1 = $item[bat hat];
							item2 = $item[bat hat];
							item3 = $item[angry agate];
						}
						print("Using Cup of 13 Jewels for " + requested + " adventures.", "blue");
						print("Cup: " + item1 + " / " + item2 + " / " + item3, "blue");
						visit_url(
							"choice.php?option=1&whichchoice=1601&pwd"
							+ "&whichitem1=" + item1.to_int()
							+ "&whichitem2=" + item2.to_int()
							+ "&whichitem3=" + item3.to_int(),
							true
						);
					}
				}
				else
				{
					item item1 = $item[none];
					item item2 = $item[none];
					item item3 = $item[none];

					// Argument 1
					if (arg1 == "meat")
						item1 = $item[376];
					else if (arg1 == "item")
						item1 = $item[3435];
					else if (arg1 == "noodle")
						item1 = $item[12225];
					else if (arg1 == "famxp")
						item1 = $item[115];
					else if (arg1 == "famw")
						item1 = $item[11790];
					else if (arg1 == "scale")
						item1 = $item[3488];
					else if (arg1 == "bat")
						item1 = $item[2624];
					else if (arg1 == "cold")
						item1 = $item[2478];
					else if (arg1 == "agate")
						item1 = $item[11133];

					// Argument 2
					if (arg2 == "meat")
						item2 = $item[376];
					else if (arg2 == "item")
						item2 = $item[3435];
					else if (arg2 == "noodle")
						item2 = $item[12225];
					else if (arg2 == "famxp")
						item2 = $item[115];
					else if (arg2 == "famw")
						item2 = $item[11790];
					else if (arg2 == "scale")
						item2 = $item[3488];
					else if (arg2 == "bat")
						item2 = $item[2624];
					else if (arg2 == "cold")
						item2 = $item[2478];
					else if (arg2 == "agate")
						item2 = $item[11133];

					// Argument 3
					if (arg3 == "meat")
						item3 = $item[376];
					else if (arg3 == "item")
						item3 = $item[3435];
					else if (arg3 == "noodle")
						item3 = $item[12225];
					else if (arg3 == "famxp")
						item3 = $item[115];
					else if (arg3 == "famw")
						item3 = $item[11790];
					else if (arg3 == "scale")
						item3 = $item[3488];
					else if (arg3 == "bat")
						item3 = $item[2624];
					else if (arg3 == "cold")
						item3 = $item[2478];
					else if (arg3 == "agate")
						item3 = $item[11133];
					
					// -------------------------------------------------
					// CHECK
					// -------------------------------------------------

					if (item1 == $item[none] ||
						item2 == $item[none] ||
						item3 == $item[none])
					{
						print("Unknown cup argument.", "red");
					}
					else
					{
						// Determine required quantities
						int needed_item1 = 1;
						int needed_item2 = 1;
						int needed_item3 = 1;
						// Add up identical items
						if (item2 == item1)
						{
							needed_item1 += 1;
							needed_item2 = 0;
						}
						if (item3 == item1)
						{
							needed_item1 += 1;
							needed_item3 = 0;
						}
						if (item3 == item2 && item3 != item1)
						{
							needed_item2 += 1;
							needed_item3 = 0;
						}
						// Check whether enough items are available
						boolean enough_items = true;
						if (needed_item1 > 0 && item_amount(item1) < needed_item1)
						{
							print("Not enough " + item1 + ". Need " + needed_item1 + ", have " + item_amount(item1) + ".", "red");
							enough_items = false;
						}
						if (needed_item2 > 0 && item_amount(item2) < needed_item2)
						{
							print("Not enough " + item2 + ". Need " + needed_item2 + ", have " + item_amount(item2) + ".", "red");
							enough_items = false;
						}
						if (needed_item3 > 0 && item_amount(item3) < needed_item3)
						{
							print("Not enough " + item3 + ". Need " + needed_item3 + ", have " + item_amount(item3) + ".", "red");
							enough_items = false;
						}
						if (enough_items)
						{
							print("Cup: " + item1 + " / " + item2 + " / " + item3, "blue");
							visit_url("inventory.php?pwd=" + my_hash() + "&action=cupof13s");
							visit_url(
								"choice.php?pwd=" + my_hash()
								+ "&whichchoice=1601&option=1"
								+ "&whichitem1=" + item1.to_int()
								+ "&whichitem2=" + item2.to_int()
								+ "&whichitem3=" + item3.to_int(),
								true
							);
						}
					}
				}
			}
			else
			{
				print("Usage: cup <item> [item] [item] | cup <12/13>", "red");
			}
		}
	}
	else if (contains_text(autumnaton, "radio"))
	{
    print("Using Allied Radio", "green");
    string lower = to_lower_case(autumnaton);
    // Default
    string radio_type = "item";
    string radio_target = "chroner";
    int radio_count = 1;
    // Determine number
    matcher count_match = create_matcher("radio.*?(\\d+)", lower);
    if (count_match.find())
    {
        radio_count = to_int(count_match.group(1));
    }
    // Effects
    if (contains_text(lower, "round"))
    {
        radio_type = "effect";
        radio_target = "ellipsoidtine";
    }
    else if (contains_text(lower, "intel"))
    {
        radio_type = "effect";
        radio_target = "intel";
    }
    else if (contains_text(lower, "boon"))
    {
        radio_type = "effect";
        radio_target = "boon";
    }
    // Items
    else if (contains_text(lower, "fuel"))
    {
        radio_type = "item";
        radio_target = "fuel";
    }
    else if (contains_text(lower, "ordnance"))
    {
        radio_type = "item";
        radio_target = "ordnance";
    }
    else if (contains_text(lower, "rations"))
    {
        radio_type = "item";
        radio_target = "rations";
    }
    else if (contains_text(lower, "handheld"))
    {
        radio_type = "item";
        radio_target = "radio";
    }
    else if (contains_text(lower, "chroner"))
    {
        radio_type = "item";
        radio_target = "chroner";
    }
    // Misc
    else if (contains_text(lower, "sniper"))
    {
        radio_type = "misc";
        radio_target = "sniper";
    }
    // Request
    else if (contains_text(lower, "request"))
    {
        radio_type = "request";
        radio_target = "request";
    }
    // Einmal-Limits
    if (radio_target == "boon"
     || radio_target == "intel"
     || radio_target == "sniper")
    {
        if (radio_count > 1)
        {
            print(radio_target + " can only be used once. Setting count to 1.", "red");
            radio_count = 1;
        }
    }
    print("Using " + radio_target + " x" + radio_count, "blue");
    for i from 1 to radio_count
    {
        cli_execute("alliedradio " + radio_type + " " + radio_target);
    }
	}
	else if(autumnaton == "drop")//also work in progress. It'll eventually be useable to get the ingredients for legendary noodle dishes from the zones you put in. Maybe other things too.
	{
		print ("Parachute");
		string last_zone = get_property("lastAdventure");
		print("Last adventure: " + last_zone);
		if (contains_text(last_zone, "Spooky Forest")) {
			int gegner = 342;
			visit_url("inventory.php?action=parachute");
			run_choice(1, "monid=" + gegner);
		}
		else {
			print("Wrong zone for parachute: " + last_zone, "red");
			print("Too be honest: I don't have " + last_zone + "in this script. Sorry.", "blue");
		}
		//add more zones
		
	}
	else if (contains_text(autumnaton, "paw"))
	{
		print("Using Monkey Paw", "green");
		string lower = to_lower_case(autumnaton);

		// Keyword -> wish mapping
		string [string] paw_items;
		paw_items["stick"]   = "shadow stick";
		paw_items["brick"]   = "shadow brick";
		paw_items["glass"]   = "shadow glass";
		paw_items["fluid"]   = "shadow fluid";
		paw_items["sausage"] = "shadow sausage";
		paw_items["sinew"]   = "shadow sinew";
		paw_items["bread"]   = "shadow bread";
		paw_items["nectar"]  = "shadow nectar";
		paw_items["flame"]   = "shadow flame";
		paw_items["ice"]     = "shadow ice";
		paw_items["skin"]    = "shadow skin";

		// Default
		string keyword = "stick";
		int wishes = 5;
		// Determine number
		matcher m = create_matcher("paw.*?(\\d+)", lower);
		if (m.find())
		{
			wishes = to_int(m.group(1));
		}
		// Find keyword
		foreach key in paw_items
		{
			if (contains_text(lower, key))
			{
				keyword = key;
				break;
			}
		}
		// Maximum 5
		if (wishes > 5)
		{
			print("Maximum is 5 wishes. Setting count to 5.", "red");
			wishes = 5;
		}
		int remaining = 5 - to_int(get_property("_monkeyPawWishesUsed"));
		if (remaining <= 0)
		{
			print("No monkey paw wishes left.", "blue");
			return;
		}
		if (wishes > remaining)
		{
			print("Only " + remaining + " wishes remaining today.", "red");
			wishes = remaining;
		}
		string wish = paw_items[keyword];
		print("Wishing for " + wish + " x" + wishes, "blue");
		for i from 1 to wishes
		{
			cli_execute("monkeypaw wish " + wish);
		}
	}
	else if(autumnaton == "head")
	{
		int shrunken = item_amount($item[shrunken head]);	
		if(shrunken > 0)
		{
			equip($item[shrunken head]);
			print ("Equipped");
		}
		else {
			print ("Shrunken Head already active");
		}
		//build function, that equips can of mixed everything, if NO offhand item is equipped. switching between can and this function (head integrating into rest)
		//reminder: kokomo farming function
	}
	else if(autumnaton == "help")
	{
		print ("'yes' sends the Autumn-aton");
		print ("'head' equips the Shrunken Head");
		print ("'paw' uses Monkey Paw wishes; enter an item and set the number of wishes (for example paw glass 2, paw brick 3, paw ice 10) (all wishes above 5 are automatically set to 5), otherwise paw stick 5 is used automatically");
		print ("->'monkey paw' offers the following possible items: brick(shadow brick), stick(shadow stick), glass(shadow...), fluid(shadow...), sausage(shadow...), sinew(shadow...), bread(shadow...), nectar(shadow...), flame(shadow...), ice(shadow...), skin(shadow...)");
		print ("'test' uses a specific item for testing");
		print ("'psa' sends my 'advertisement' to clan chat");
		print ("'mine' mines in Itznotyerzitz Mine while you have the Loded effect");
		print ("'mimic' uses a Mimic Egg and selects a specific monster; enter a number to set the number of eggs to use (for example mimic 2, mimic 3,...), otherwise automatically mimic 1");
		print ("'plan' verwendet crafting plans, enter a number to set the number of plans to use (for example plan 2, plan 3,...), otherwise automatically plan 1");
		print ("'pocket' uses Cargo Cultist Shorts and opens a pocket in a specific order (660, 600, 524, 517, 590, 46, 105, 275, 567, 651, 111, 537, 88, 4, 523, 506, 197, 322, 409, 642, 121, 533, 587, 653)");
		print ("'radio' uses an Allied Radio Backpack or Handheld Allied Radio; enter a keyword and set the number of radios to use (e.g. radio chroner 2, radio fuel 3,...), otherwise automatically radio chroner 1");
		print ("->'allied radio backpack oder handheld allied radio' offer the following possible keywords: chroner, round (gives 'ellipsoidtine'), intel, boon, fuel, ordnance, rations, handheld, sniper");
		print ("'cup' uses Cup of 13s (for example cup 12, cup 13, cup item meat item,...). Important: With exactly 12 available Jewels, cup 13 automatically becomes cup 12; with fewer than 12 it is not executed; 'cup word' becomes 'cup word word word' and 'cup wordA wordB' becomes 'cup wordA wordB wordA'");
		print ("->'cup of 13s' offers following codewords: noodle: +50% item; item: +50% item; cold: +5 cold resistance; meat: +100% meat; famxp: +5 famxp; famw: +5 famweight; scale: 4 advs; bat: 5 advs; agate: 3 advs; 12: 3x clown whip; 13: 2x bat hat + 1x angry agate");
		print ("'drop' uses a parachute to fight a specific monster in a location");
		print ("'astral' runs Astral Mushroom adventures 25 times");
		print ("'skeleton' adventures 25 times in the Skeleton Store");
		print ("'shadow' adventures 25 times in the Shadow Rift");
		print ("'crimbo' collects all gems from piles of elemental gems and gathers diamonds from gem veins. Prioritising what you have least of. Set the number of adventures (for example crimbo 2, crimbo 300, crimbo 10) otherwise all advs will be used.");
		print ("'crimbogem' collects all gems according to your settings. Set the type of gem you want and the number of adventures (for example crimbogem hot 2, crimbogem cold 300, crimbogem sleaze 10, stench, spooky, none (none will aim for all kinds of gem veins)) otherwise all advs will be used.");
		print ("'rufus' calls Rufus, adventures in the Shadow Rift, gets an artifact, and goes to the forest (shadow items)");
		print ("'cyber' adventures in Cyberrealm until it is finished");
		print ("'crypt' adventures in every corner of the Crypt until it is finished");
		print ("'hobo' adventures in Hobopolis; enter a location and set the number of adventures (for example hobo town 2, hobo burn 300, hobo ahbg 10), otherwise hobo town 25 is used automatically");
		print ("->'hobo' offers the following locations: sewer(Hobopolis sewers), ahbg(The Ancient Hobo Burial Ground), burn(Burnbarrel Blvd.), expo(Exposure Esplanade), pld(The Purple Light District), heap(The Heap), town(Hobopolis Town Square)");
		print ("'dread' adventures in Dreadsylvania; enter a location and set the number of adventures (for example dread village 2, dread castle 300, dread woods 10), otherwise dread village 25 is used automatically");
		print ("'go' adventures in the selected location; enter the location (Important: the name must be the same as in KoL), set the number of adventures (for example go The Spooky Forest 2, go Barf Mountain 300, go Megalo-City 10)");
		print ("'all' adventures until all adventures are used up in the Bad Trip location");
	}
	else
    {
        print("Unknown value: " + autumnaton);
    }
}
