import json
import psycopg2

def ingestar_datos_desde_api():
    print("Iniciando conexión con el origen de datos (API simulada)...")
    
    try:
        with open('/app/datos_api.json', 'r') as file:
            ventas_joyeria = json.load(file)
        print(f"API respondida con éxito. Obtenidos {len(ventas_joyeria)} registros de alta joyería.")
    except Exception as e:
        print(f"Error al conectar con la API: {e}")
        return

    try:
        conn = psycopg2.connect(
            host="postgresdb",  
            database="mi_proyecto_db",
            user="thais_user",
            password="contrasena", # <-- ¡Tu contraseña real configurada!
            port="5432"
        )
        cursor = conn.cursor()
        
        print("Conectado a Postgresdb interna. Insertando datos...")
        
        for venta in ventas_joyeria:
            cursor.execute(
                """
                INSERT INTO public.registro_ventas (id_usuario, id_vendedor, producto, cantidad, precio_unitario, total, fecha_venta)
                VALUES (%s, %s, %s, %s, %s, %s, %s);
                """,
                (
                    venta['id_usuario'], 
                    venta['id_vendedor'], 
                    venta['producto'], 
                    venta['cantidad'], 
                    venta['precio_unitario'], 
                    venta['total'], 
                    venta['fecha_venta']
                )
            )
        
        conn.commit()
        print("¡Proceso completado! Los datos de la API se han guardado en la base de datos.")
        
    except Exception as e:
        print(f"Error durante la inserción en la base de datos: {e}")
    finally:
        if 'cursor' in locals(): cursor.close()
        if 'conn' in locals(): conn.close()

if __name__ == "__main__":
    ingestar_datos_desde_api()
