   /// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if(move_checkpoint)
{
	vel_h = 0;
	vel_v = 0;
	if(image_index >= image_number-1)
	{
		var _to_start = true;
		
		if(instance_exists(obj_checkpoint)){
			if(obj_checkpoint.flag_ativa){
				x = obj_checkpoint.x;
				y = obj_checkpoint.y-5;
				_to_start = false;
			}
		}
		
		if(_to_start)
		{
			x = Obj_start.x;
			y = Obj_start.y;
		}
		muda_sprite(Spr_payer_enter);
	}
	if(sprite_index == Spr_payer_enter)
	{
		if(image_index >= image_number-1)
		{
			move_checkpoint = false;
		}
	}
}