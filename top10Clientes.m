function [t] = top10Clientes(ax)
%% Conexión
conn = database('gastroprueba');

%% Query
query = ['SELECT u.nombre, COUNT(p.id) AS cantidad ' ...
         'FROM usuarios u INNER JOIN pedidos p ' ...
         'ON u.id = p.usuario_id ' ...
         'GROUP BY u.nombre ' ...
         'ORDER BY cantidad DESC ' ...
         'LIMIT 10;'];

%% Ejecutar
data = fetch(conn, query);

%% Cerrar conexión
close(conn);
clear conn query;

%% Convertir a tabla
if isstruct(data)
    t = struct2table(data);
elseif iscell(data)
    t = cell2table(data, 'VariableNames', {'CLIENTE', 'CANTIDAD'});
else
    t = data;
end

%% Gráfica
if ~isempty(t)
    if nargin < 1 || isempty(ax)
        figure('Name','Top 10 Clientes', 'NumberTitle','off');
        ax = gca;
    end
    bar(ax, t.cantidad, 'FaceColor', [0.2, 0.6, 0.8]);
    ylabel(ax, 'Cantidad de pedidos');
    title(ax, 'Top Clientes con más pedidos');
    xticks(ax, 1:height(t));
    xticklabels(ax, t.nombre);
    xtickangle(ax, 45);
    grid on;
    disp(t);
end
end