function [t] = pedidosPorMesAnio(mes, anio)
%% Conexión
conn = database('gastroprueba');

%% Query
query = sprintf(['SELECT p.id, p.fecha, u.nombre, p.total, p.estado ' ...
         'FROM pedidos p INNER JOIN usuarios u ' ...
         'ON p.usuario_id = u.id ' ...
         'WHERE MONTH(p.fecha) = %d ' ...
         'AND YEAR(p.fecha) = %d ' ...
         'ORDER BY p.fecha ASC;'], mes, anio);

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
        {'ID', 'FECHA', 'CLIENTE', 'TOTAL', 'ESTADO'});
else
    t = data;
end

disp(t);
end