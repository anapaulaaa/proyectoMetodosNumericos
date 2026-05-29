function graficaPedidosPorEstado(ax)
%% Conexión
conn = database('gastroprueba');

%% Query
query = ['SELECT estado, COUNT(id) AS cantidad, SUM(total) AS total_dinero ' ...
         'FROM pedidos ' ...
         'GROUP BY estado ' ...
         'ORDER BY cantidad DESC;'];

%% Ejecutar
data = fetch(conn, query);

%% Cerrar conexión
close(conn);
clear conn query;

%% Convertir a tabla
if isstruct(data)
    t = struct2table(data);
elseif iscell(data)
    t = cell2table(data, 'VariableNames', {'ESTADO', 'CANTIDAD', 'TOTAL_DINERO'});
else
    t = data;
end

%% Gráfica
if ~isempty(t)
    if nargin < 1 || isempty(ax)
        ax = gca;
    end
    bar(ax, t.cantidad, 'FaceColor', [0.4, 0.7, 0.3]);
    ylabel(ax, 'Cantidad de pedidos');
    title(ax, 'Pedidos por Estado');
    xticks(ax, 1:height(t));
    xticklabels(ax, t.estado);
    xtickangle(ax, 45);
    grid on;
    disp(t);
end
end