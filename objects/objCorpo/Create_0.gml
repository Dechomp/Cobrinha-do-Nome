//Crio um identificador para cada parte do corpo
if ! variable_global_exists("idCorpo"){
	global.idCorpo = 1
}
else{
	global.idCorpo ++
}

//Recebo o identificador
identificador = global.idCorpo

if identificador == 1{
	x = objCabeca.x + 32
	y = objCabeca.y + 64
}