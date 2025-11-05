#region Movimentação
	//Teclas
	teclaCima = keyboard_check(vk_up) or keyboard_check(ord("W"))
	teclaBaixo = keyboard_check(vk_down) or keyboard_check(ord("S"))
	teclaEsquerda = keyboard_check(vk_left) or keyboard_check(ord("A"))
	teclaDireita = keyboard_check(vk_right) or keyboard_check(ord("D"))
	
	//Só pode escolher uma direção por vez
	//Adiciono uma condição para ele não virar para o lado oposto o qual ele está indo
	if teclaCima and direcaoVertical != 1{
		//Vai para cima
		direcaoVertical = -1
		
		//Zera a direção horizontal
		direcaoHorizontal = 0
		
		//Vira a imagem para cima
		image_angle = 270
	}
	else if teclaBaixo and direcaoVertical != -1{
		//Vai para baixo
		direcaoVertical = 1
		
		//Zera a direção horizontal
		direcaoHorizontal = 0
		
		//Vira a imagem para baixo
		image_angle = 90
	}
	else if teclaEsquerda and direcaoHorizontal != 1{
		//Vai para esquerda
		direcaoHorizontal = -1
		
		//Zera a direção vertical
		direcaoVertical = 0
		
		//Vira a imagem para esquerda
		image_angle = 0
	}
	else if teclaDireita and direcaoHorizontal != -1{
		//Vai para direita
		direcaoHorizontal = 1
		
		//Zera a direção vertical
		direcaoVertical = 0
		
		//Vira a imagem para direita
		image_angle = 180
	}
	
	//Soma as direções com a velocidade
	x +=  direcaoHorizontal * velocidade
	y += direcaoVertical * velocidade
	
#endregion