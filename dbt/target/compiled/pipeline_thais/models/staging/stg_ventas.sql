with source_data as (
    select * from "mi_proyecto_db"."public"."registro_ventas"
)

select
    id_venta,
    id_usuario,
    total,
    fecha_venta
from source_data