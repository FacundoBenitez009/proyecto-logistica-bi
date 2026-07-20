-- 1. Insertar Clientes de prueba
INSERT INTO clientes (cliente_id, nombre_cliente, ciudad) VALUES
(1, 'Supermercados Total', 'Asunción'),
(2, 'Distribuidora Norte', 'Mariano Roque Alonso'),
(3, 'Logística Central', 'San Lorenzo');

-- 2. Insertar Productos de prueba
INSERT INTO productos (producto_id, nombre_producto, categoria) VALUES
(101, 'Caja de Alimentos Estándar', 'Alimentos'),
(102, 'Pack Bebidas Sin Alcohol', 'Bebidas'),
(103, 'Kit de Limpieza Hogar', 'Limpieza');

-- 3. Insertar Pedidos y Entregas de prueba
-- Analicemos los casos para el OTIF:
-- Pedido 1: ¡OTIF Perfecto! Llegó en fecha (15/07) y cantidad completa (100).
-- Pedido 2: FALLÓ ON-TIME. Llegó tarde (19/07 en vez de 18/07).
-- Pedido 3: FALLÓ IN-FULL. Llegó a tiempo, pero entregaron 40 de las 50 unidades.
-- Pedido 4: FALLÓ AMBOS. Llegó tarde y con menos cantidad.
-- Pedido 5: ¡OTIF Perfecto! Llegó antes de tiempo y completo.
INSERT INTO pedidos_entregas (pedido_id, cliente_id, producto_id, fecha_pedido, fecha_prometida, fecha_entrega_real, cantidad_pedida, cantidad_entregada) VALUES
(5001, 1, 101, '2026-07-10', '2026-07-15', '2026-07-15', 100, 100),
(5002, 2, 102, '2026-07-11', '2026-07-18', '2026-07-19', 200, 200),
(5003, 3, 103, '2026-07-12', '2026-07-16', '2026-07-16', 50,  40),
(5004, 1, 102, '2026-07-13', '2026-07-17', '2026-07-20', 80,  75),
(5005, 2, 101, '2026-07-14', '2026-07-19', '2026-07-18', 150, 150);
