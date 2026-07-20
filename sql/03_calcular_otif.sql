SELECT 
    pedido_id,
    fecha_prometida,
    fecha_entrega_real,
    cantidad_pedida,
    cantidad_entregada,
    
    -- 1. Evaluar si se entregó A TIEMPO (On-Time)
    CASE 
        WHEN fecha_entrega_real <= fecha_prometida THEN 1 
        ELSE 0 
    END AS on_time,

    -- 2. Evaluar si se entregó COMPLETO (In-Full)
    CASE 
        WHEN cantidad_entregada = cantidad_pedida THEN 1 
        ELSE 0 
    END AS in_full,

    -- 3. Evaluar si cumple AMBAS condiciones (OTIF)
    CASE 
        WHEN fecha_entrega_real <= fecha_prometida AND cantidad_entregada = cantidad_pedida THEN 1 
        ELSE 0 
    END AS otif
FROM pedidos_entregas;
