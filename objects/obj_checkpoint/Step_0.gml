if(flag_start && !flag_ativa){
	muda_sprite(spr_ckp_flag_out);

	if(image_index >= image_number-1)
	{
		muda_sprite(spr_ckp_flag_idle);
		flag_ativa = true;

		if(proxima_room != -1){
			alarm[0] = 90;
		}
	}
}

if(!flag_start && !flag_ativa){
	muda_sprite(spr_ckp_haste);
	
}