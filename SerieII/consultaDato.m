function [resultado] = consultaDato()

%% Make connection to database
conn = mysql('matlab2303','root','');

% Set query to execute on the database
query = ['SELECT ID_DATO, VALOR_X, VALOR_Y ' ...
         'FROM matlab2303.dato ' ...
         'WHERE estado = 1 ' ...
         'ORDER BY ID_DATO DESC'];

%% Execute query and fetch results
data = fetch(conn,query);

%% Close connection to database
close(conn)

%% Clear variables
clear conn query

%% Convertir resultado
if isstruct(data)
    resultado = struct2table(data);
elseif iscell(data)
    resultado = cell2table(data);
else
    resultado = data;
end

end