function insertarDato(valorX,valorY,idUsuario)

conexion = mysql("matlab2303","root","Dano0556");

query = sprintf(['INSERT INTO dato ' ...
    '(ESTADO,VALOR_X,VALOR_Y,ID_USUARIOS) ' ...
    'VALUES (%d,%.2f,%.2f,%d);'], ...
    1, valorX, valorY, idUsuario);

execute(conexion,query);

close(conexion);
clear conexion query

end