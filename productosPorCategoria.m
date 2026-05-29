function [t] = productosPorCategoria(categoria)
%% Conexión
conn = database('gastroprueba');

%% Query
query = sprintf(['SELECT p.id, p.nombre, p.descripcion, p.precio, p.disponible ' ...
         'FROM productos p INNER JOIN categorias c ' ...
         'ON p.categoria_id = c.id ' ...
         'WHERE c.nombre = ''%s'' ' ...
         'ORDER BY p.nombre ASC;'], categoria);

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
        {'ID', 'NOMBRE', 'DESCRIPCION', 'PRECIO', 'DISPONIBLE'});
else
    t = data;
end

disp(t);
end