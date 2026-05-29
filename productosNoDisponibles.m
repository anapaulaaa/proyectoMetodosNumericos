function [t] = productosNoDisponibles()
%% Conexión
conn = database('gastroprueba');

%% Query
query = ['SELECT p.nombre, p.descripcion, p.precio, c.nombre AS categoria ' ...
         'FROM productos p INNER JOIN categorias c ' ...
         'ON p.categoria_id = c.id ' ...
         'WHERE p.disponible = 0 ' ...
         'ORDER BY c.nombre ASC;'];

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
        {'NOMBRE', 'DESCRIPCION', 'PRECIO', 'CATEGORIA'});
else
    t = data;
end

disp(t);
end