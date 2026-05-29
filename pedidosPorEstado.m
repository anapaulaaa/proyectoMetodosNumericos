function [t] = pedidosPorEstado(estado)
%% Conexión
conn = database('gastroprueba');

%% Query
query = sprintf(['SELECT p.id, p.fecha, u.nombre, p.total, p.direccion_entrega ' ...
         'FROM pedidos p INNER JOIN usuarios u ' ...
         'ON p.usuario_id = u.id ' ...
         'WHERE p.estado = ''%s'' ' ...
         'ORDER BY p.fecha ASC;'], estado);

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
        {'ID', 'FECHA', 'CLIENTE', 'TOTAL', 'DIRECCION'});
else
    t = data;
end

disp(t);
end