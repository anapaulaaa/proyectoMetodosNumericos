function [t] = detallePedido(pedido_id)
%% Conexión
conn = database('gastroprueba');

%% Query
query = sprintf(['SELECT pr.nombre, dp.cantidad, dp.precio_unitario, ' ...
         '(dp.cantidad * dp.precio_unitario) AS subtotal ' ...
         'FROM detalle_pedidos dp INNER JOIN productos pr ' ...
         'ON dp.producto_id = pr.id ' ...
         'WHERE dp.pedido_id = %d;'], pedido_id);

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
        {'PRODUCTO', 'CANTIDAD', 'PRECIO_UNITARIO', 'SUBTOTAL'});
else
    t = data;
end

disp(t);
end