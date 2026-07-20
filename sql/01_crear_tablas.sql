-- 1. Crear la tabla de Clientes
CREATE TABLE clientes (
    cliente_id INT PRIMARY KEY,
    nombre_cliente VARCHAR(100),
    ciudad VARCHAR(50)
);

-- 2. Crear la tabla de Productos
CREATE TABLE productos (
    producto_id INT PRIMARY KEY,
    nombre_producto VARCHAR(100),
    categoria VARCHAR(50)
);

-- 3. Crear la tabla de Pedidos y Entregas (Métrica OTIF)
CREATE TABLE pedidos_entregas (
    pedido_id INT PRIMARY KEY,
    cliente_id INT,
    producto_id INT,
    fecha_pedido DATE,
    fecha_prometida DATE,       -- Clave para el "On-Time" (A tiempo)
    fecha_entrega_real DATE,    -- Si esta es <= fecha_prometida, ¡llegó a tiempo!
    cantidad_pedida INT,        -- Clave para el "In-Full" (Completo)
    cantidad_entregada INT      -- Si esta es = cantidad_pedida, ¡llegó completo!
);
