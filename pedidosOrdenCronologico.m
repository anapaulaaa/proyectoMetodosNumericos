function [t] = pedidosOrdenCronologico()
%% Conexión
conn = database('gastroprueba');

%% Query
query = ['SELECT p.id, p.fecha, u.nombre, p.total, p.estado, p.direccion_entrega ' ...
         'FROM pedidos p INNER JOIN usuarios u ' ...
         'ON p.usuario_id = u.id ' ...
         'ORDER BY p.fecha ASC;'];

%% Ejecutar
data = fetch(conn, query);

%% Cerrar conexión
close(conn);
clear conn query;

%% Convertir a tabla
if isstruct(data)
    t = struct2table(data);
elseif iscell(data)
    t = cell2table(data, 'VariableNames', ...
        {'ID', 'FECHA', 'CLIENTE', 'TOTAL', 'ESTADO', 'DIRECCION'});
else
    t = data;
end

disp(t);
end