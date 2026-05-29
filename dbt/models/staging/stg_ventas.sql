with source_data as (
    select * from {{ source('raw', 'registro_ventas') }}
)

select
    id_venta,
    id_usuario,
    total,
    fecha_venta
from source_data
