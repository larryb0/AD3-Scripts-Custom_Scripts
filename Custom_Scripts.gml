function check_object_type () {
	switch (sprite_index)
	{
		case sMC_Down :
			oCheck_Main.y = o_MC.y + sprite_get_height(sMC_Down)/2;
			oCheck_Main.x = o_MC.x
		break;
		
		case sMC_Left :
			oCheck_Main.x = o_MC.x - sprite_get_width(sMC_Left)/2;
			oCheck_Main.y = o_MC.y;
		break;
		
		case sMC_Right :
			oCheck_Main.x = o_MC.x + sprite_get_width(sMC_Right)/2;
			oCheck_Main.y = o_MC.y;
		break;
		
		case sMC_Up :
			oCheck_Main.y = o_MC.y - sprite_get_height(sMC_Up)/2;
			oCheck_Main.x = o_MC.x;
		break;
	}
		
}