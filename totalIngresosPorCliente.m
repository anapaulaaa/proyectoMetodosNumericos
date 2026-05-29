function [t] = totalIngresosPorCliente()
%% Conexión
conn = database('gastroprueba');

%% Query
query = ['SELECT u.nombre, COUNT(p.id) AS total_pedidos, SUM(p.total) AS total_gastado ' ...
         'FROM usuarios u INNER JOIN pedidos p ' ...
         'ON u.id = p.usuario_id ' ...
         'GROUP BY u.nombre ' ...
         'ORDER BY total_gastado DESC;'];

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
        {'CLIENTE', 'TOTAL_PEDIDOS', 'TOTAL_GASTADO'});
else
    t = data;
end

disp(t);
end