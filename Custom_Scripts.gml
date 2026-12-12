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
				if (!instance_exists(oProduce_Box)) {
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
				}
			break;
			
			case CLASS.BACKROOM_PRODUCE :
				if (!instance_exists(oProduce_Box)) {
					if (place_meeting(x,y,oBack_Apples)) {
						with (instance_create_layer(x,y,"Instances",oProduce_Box)) {
							image_index = 0;
						}
					}
					else if (place_meeting(x,y,oBack_Lemons)) {
						with (instance_create_layer(x,y,"Instances",oProduce_Box)) {
							image_index = 1;							
						}					
					}
					else if (place_meeting(x,y,oBack_Limes)) {
						with (instance_create_layer(x,y,"Instances",oProduce_Box)) {
							image_index = 2;							
						}				
					}
					else if (place_meeting(x,y,oBack_Oranges)) {
						with (instance_create_layer(x,y,"Instances",oProduce_Box)) {
							image_index = 3;							
						}					
					}
					else if (place_meeting(x,y,oBack_Red_Onions)) {
						with (instance_create_layer(x,y,"Instances",oProduce_Box)) {
							image_index = 4;							
						}					
					}
					else if (place_meeting(x,y,oBack_White_Onions)) {
						with (instance_create_layer(x,y,"Instances",oProduce_Box)) {
							image_index = 5;							
						}					
					}
				}
			break;
			
			case CLASS.SHOPKEEPER :
				with (oShopkeep) {
					minigame.live = true;
				}
			break;
		}
	}
	
	if (mouse_right) {
		switch (target_type) {
			case CLASS.PRODUCE:
				if (!instance_exists(oProduce_Box)) {
					if (place_meeting(x,y,oApples)) {
						if (oApples.image_index > 0 and oMC.player.inventory.produce.apples > 0) {
							oApples.image_index--;
							oMC.player.inventory.produce.apples--;
						}
					}
					else if (place_meeting(x,y,oLemons)) {
						if (oLemons.image_index > 0 and oMC.player.inventory.produce.lemons > 0) {
							oLemons.image_index--;
							oMC.player.inventory.produce.lemons--;
						}
					}
					else if (place_meeting(x,y,oLimes)) {

						if (oLimes.image_index > 0 and oMC.player.inventory.produce.limes > 0) {
							oLimes.image_index--;
							oMC.player.inventory.produce.limes--;
						}					
					}
					else if (place_meeting(x,y,oOranges)) {

						if (oOranges.image_index > 0 and oMC.player.inventory.produce.oranges > 0) {
							oOranges.image_index--;
							oMC.player.inventory.produce.oranges--;
						}					
					}
					else if (place_meeting(x,y,oRed_Onions)) {

						if (oRed_Onions.image_index > 0 and oMC.player.inventory.produce.red_onions > 0) {
							oRed_Onions.image_index--;
							oMC.player.inventory.produce.red_onions--;
						}
					}
					else if (place_meeting(x,y,oWhite_Onions)) {

						if (oWhite_Onions.image_index > 0 and oMC.player.inventory.produce.white_onions > 0) {
							oWhite_Onions.image_index--;
							oMC.player.inventory.produce.white_onions--;
						}
					}
				}
				else {
					if (place_meeting(x,y,oApples)) {
						if (oApples.image_index > 0) {
							oApples.image_index--;
						}
					}
					else if (place_meeting(x,y,oLemons)) {
						if (oLemons.image_index > 0) {
							oLemons.image_index--;
						}
					}
					else if (place_meeting(x,y,oLimes)) {
						if (oLimes.image_index > 0) {
							oLimes.image_index--;
						}
					}
					else if (place_meeting(x,y,oOranges)) {
						if (oOranges.image_index > 0) {
							oOranges.image_index--;
						}
					}
					else if (place_meeting(x,y,oRed_Onions)) {
						if (oRed_Onions.image_index > 0) {
							oRed_Onions.image_index--;
						}
					}
					else if (place_meeting(x,y,oWhite_Onions)) {
						if (oWhite_Onions.image_index > 0) {
							oWhite_Onions.image_index--;
						}
					}
				}
			break;
			
			
			case CLASS.BACKROOM_PRODUCE :
			if (instance_exists(oProduce_Box)) {
					if (place_meeting(x,y,oBack_Apples) and oProduce_Box.image_index == 0) {
						with (oProduce_Box) {
							instance_destroy();	
						}
					}
					else if (place_meeting(x,y,oBack_Lemons) and oProduce_Box.image_index == 1) {
						with (oProduce_Box) {
							instance_destroy();	
						}
					}
					else if (place_meeting(x,y,oBack_Limes) and oProduce_Box.image_index == 2) {
						with (oProduce_Box) {
							instance_destroy();	
						}	
					}
					else if (place_meeting(x,y,oBack_Oranges) and oProduce_Box.image_index == 3) {
						with (oProduce_Box) {
							instance_destroy();	
						}
					}
					else if (place_meeting(x,y,oBack_Red_Onions) and oProduce_Box.image_index == 4) {
						with (oProduce_Box) {
							instance_destroy();	
						}
					}
					else if (place_meeting(x,y,oBack_White_Onions) and oProduce_Box.image_index == 5) {
						with (oProduce_Box) {
							instance_destroy();	
						}
					}				
			}
			break;
			
			case CLASS.SHOPKEEPER:
			
			break;
		}	
	}
}

function create_shopping_list_NPC () {
	randomize();
	var random_number = irandom_range(1,6);
	var shopping_list_alpha = array_create(random_number);
	for (var i = 0; i < random_number; i++) {
		var random_item_number = irandom_range(1,6);
		switch (random_item_number) {
			case 1 :
				array_set(shopping_list_alpha,i,oApples);
			break;
			
			case 2 :
				array_set(shopping_list_alpha,i,oLemons);
			break;
			
			case 3 :
				array_set(shopping_list_alpha,i,oLimes);
			break;
			
			case 4 :
				array_set(shopping_list_alpha,i,oRed_Onions);
			break;
			
			case 5 :
				array_set(shopping_list_alpha,i,oWhite_Onions);
			break;
			
			case 6 :
				array_set(shopping_list_alpha,i,oOranges);
			break;
		}
	}
	return shopping_list_alpha;
}