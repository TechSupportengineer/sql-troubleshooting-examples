-- Fixing missing column error in view
-- Original error: column "obsequio" does not exist

CREATE OR REPLACE VIEW ventas_detalle AS
SELECT 
    v.id_venta,
    v.fecha,
    p.nombre_producto,
    v.obsequio, -- Added missing column
    v.tipo_pago,
    v.descuento
FROM ventas v
JOIN productos p ON v.id_producto = p.id_producto;
