/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

 //codigo para controlar a colisao 
var _colisaox, _colisaoy;
_colisaox = instance_place(x+vel_h,y,obj_bloco);
_colisaoy = instance_place(x,y+vel_v,obj_bloco)

if(_colisaox)
{
	//colisao a direita
	if(vel_h > 0)
	{
		x = _colisaox.bbox_left+(x-bbox_right);
	}
	//colisao a esquerda
	if(vel_h < 0)
	{
		x = _colisaox.bbox_right+(x-bbox_left);

	}
	vel_h = 0;
}


if(_colisaoy)
{
		//colisao a direita
	if(vel_v > 0)
	{
		y = _colisaoy.bbox_top+(y-bbox_bottom);
	}
	//colisao a esquerda
	if(vel_v < 0)
	{
		y = _colisaoy.bbox_bottom+(y-bbox_top);

	}
	vel_v = 0;
}
 
x += vel_h;
y += vel_v;