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
				var check_stat_max = oMC.player.stats.produce_carrying_capacity;
				var apples_inv = oMC.player.inventory.produce.apples;
				var lemons_inv = oMC.player.inventory.produce.lemons;
				var limes_inv = oMC.player.inventory.produce.limes;
				var oranges_inv = oMC.player.inventory.produce.oranges;
				var red_onions_inv = oMC.player.inventory.produce.red_onions;
				var white_onions_inv = oMC.player.inventory.produce.white_onions;
				//show_debug_message(string("START Total on hand ") + string(oMC.totals.inventory.produce))				
				if (place_meeting(x,y,oApples)) {
					if (oMC.totals.inventory.produce < oMC.player.stats.produce_carrying_capacity) {
						oApples.image_index++;
						oMC.player.inventory.produce.apples++;
					}
				}
				else if (place_meeting(x,y,oLemons)) {
					oLemons.image_index++;
				}
				else if (place_meeting(x,y,oLimes)) {
					oLimes.image_index++;
				}
				else if (place_meeting(x,y,oOranges)) {
					oOranges.image_index++;
				}
				else if (place_meeting(x,y,oRed_Onions)) {
					oRed_Onions.image_index++;
				}
				else if (place_meeting(x,y,oWhite_Onions)) {
					oWhite_Onions.image_index++;
				}
				//show_debug_message(string("END Apples on hand ") + string(oMC.player.inventory.produce.apples))

				
			break;
			
			case CLASS.NPC :
			
			break;
		}
	}	
}