function anularDato(idDato)

conexion = mysql("matlab2303","root","Dano0556");

query = sprintf('UPDATE dato SET ESTADO = 0 WHERE ID_DATO = %d', idDato);

execute(conexion,query);

close(conexion);
clear conexion query

end