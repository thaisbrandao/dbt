with source_data as (
    select * from {{ source('raw', 'usuarios') }}
)

select
    id as usuario_id,
    upper(nombre) as nombre_limpio,
    email,
    fecha_registro
from source_data
