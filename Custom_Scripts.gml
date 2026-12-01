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