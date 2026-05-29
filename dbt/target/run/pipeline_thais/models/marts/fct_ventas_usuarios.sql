
  create view "mi_proyecto_db"."staging"."fct_ventas_usuarios__dbt_tmp"
    
    
  as (
    with usuarios as (
    select * from "mi_proyecto_db"."staging"."stg_usuarios"
),

ventas as (
    select * from "mi_proyecto_db"."staging"."stg_ventas"
)

select
    u.usuario_id,
    u.nombre_limpio as cliente,
    u.email,
    count(v.id_venta) as total_compras,
    coalesce(sum(v.total), 0) as total_invertido
from usuarios u
left join ventas v on u.usuario_id = v.id_usuario
group by u.usuario_id, u.nombre_limpio, u.email
  );