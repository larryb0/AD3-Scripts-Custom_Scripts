function check_object_type () {
	switch (sprite_index)
	{
		case sMC_Down :
			oCheck_Main.y = oMC.y + sprite_get_height(sMC_Down)/2;
			oCheck_Main.x = oMC.x
		break;
		
		case sMC_Left :
			oCheck_Main.x = oMC.x - sprite_get_width(sMC_Left)/2;
			oCheck_Main.y = oMC.y + sprite_get_height(sMC_Left)/3;
		break;
		
		case sMC_Right :
			oCheck_Main.x = oMC.x + sprite_get_width(sMC_Right)/2;
			oCheck_Main.y = oMC.y + sprite_get_height(sMC_Right)/3;
		break;
		
		case sMC_Up :
			oCheck_Main.y = oMC.y - sprite_get_height(sMC_Up)/4;
			oCheck_Main.x = oMC.x;
		break;
	}
		
}

function interact () {
	if (mouse_left) {
		switch (target_type) {
			case CLASS.PRODUCE :
				//show_debug_message(string("START Total on hand ") + string(oMC.totals.inventory.produce))				
				if (place_meeting(x,y,oApples)) {
					if (oMC.totals.inventory.produce < oMC.player.stats.produce_carrying_capacity) {
						oApples.image_index++;
						oMC.player.inventory.produce.apples++;
					}
				}
				else if (place_meeting(x,y,oLemons)) {
					if (oMC.totals.inventory.produce < oMC.player.stats.produce_carrying_capacity) {
						oLemons.image_index++;
						oMC.player.inventory.produce.lemons++;
					}
				}
				else if (place_meeting(x,y,oLimes)) {

					if (oMC.totals.inventory.produce < oMC.player.stats.produce_carrying_capacity) {
						oLimes.image_index++;
						oMC.player.inventory.produce.limes++;
					}					
				}
				else if (place_meeting(x,y,oOranges)) {

					if (oMC.totals.inventory.produce < oMC.player.stats.produce_carrying_capacity) {
						oOranges.image_index++;
						oMC.player.inventory.produce.oranges++;
					}					
				}
				else if (place_meeting(x,y,oRed_Onions)) {

					if (oMC.totals.inventory.produce < oMC.player.stats.produce_carrying_capacity) {
						oRed_Onions.image_index++;
						oMC.player.inventory.produce.red_onions++;
					}
				}
				else if (place_meeting(x,y,oWhite_Onions)) {

					if (oMC.totals.inventory.produce < oMC.player.stats.produce_carrying_capacity) {
						oWhite_Onions.image_index++;
						oMC.player.inventory.produce.white_onions++;
					}
				}
				//show_debug_message(string("END Apples on hand ") + string(oMC.player.inventory.produce.apples))
				//show_debug_message(string("END Total on hand ") + string(oMC.totals.inventory.produce))	
				
			break;
			
			case CLASS.SHOPKEEPER :
			
			break;
		}
	}	
}