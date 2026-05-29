
  create view "mi_proyecto_db"."staging"."stg_usuarios__dbt_tmp"
    
    
  as (
    with source_data as (
    select * from "mi_proyecto_db"."public"."usuarios"
)

select
    id as usuario_id,
    upper(nombre) as nombre_limpio,
    email,
    fecha_registro
from source_data
  );