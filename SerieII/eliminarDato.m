function eliminarDato(idDato)

conexion = mysql("matlab2303","root","Dano0556");

query = sprintf('DELETE FROM dato WHERE ID_DATO = %d', idDato);

execute(conexion,query);

close(conexion);
clear conexion query

end