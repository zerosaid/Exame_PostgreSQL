
-- indices

CREATE INDEX idx_renta_cliente ON rentas(cliente_id);

CREATE INDEX idx_pagos_cliente ON pagos(cliente_id);

CREATE INDEX idx_inventario_sucursal_pelicula ON inventario(sucursales_id, peliculas_id);

-- AIUDA PROFE NO ME PONGA 0

-- Vista
CREATE OR REPLACE VIEW vista_peliculas_disponibles AS
SELECT s.sucursales_id, s.nombre AS Nombre_Sucursal, p.peliculas_id, p.titulo as titulo, g.name AS Genero,
       i.copias_totales, i.copias_en_renta, p.precio_renta
FROM inventario i
JOIN sucursales s USING(sucursales_id)
JOIN peliculas p USING(peliculas_id)
LEFT JOIN generos g USING(generos_id);

select * from vista_peliculas_disponibles;

-- Procedimiento para registrar pagos

CREATE PROCEDURE pro_registrar_pagos(
    p_cliente_id INT,
    p_monto NUMERIC,
    p_metodo TEXT,
    p_nota_del_cliente TEXT
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM clientes WHERE cliente_id = p_cliente_id) THEN
        RAISE EXCEPTION 'Cliente % no existe', p_cliente_id;
    END IF;

    IF p_monto <= 0 THEN
        RAISE EXCEPTION 'El monto debe ser mayor que 0. Monto recibido: %', p_monto;
    END IF;

    INSERT INTO pagos(cliente_id, monto, metod, nota_del_cliente)
    VALUES (p_cliente_id, p_monto, p_metodo, p_nota_del_cliente);

END;
$$;

-- DROP PROCEDURE IF EXISTS pro_registrar_pagos(INT, NUMERIC, TEXT, TEXT);


call pro_registrar_pagos(1, 20.00, 'Tarjeta', 'Pago extra');

-- ++++ Este llamado demuestra que el procedimiento tomas exepciones correctamente
begin;
    call pro_registrar_pagos(9999, 50.00, 'Efectivo', 'Pago inválido demo');
commit;
-- ++++