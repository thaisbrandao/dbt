======================================================================
PIPELINE DE INGENIERÍA DE DATOS Y ANALÍTICA: ALTA JOYERÍA Y GEMAS VIP
======================================================================

Este repositorio contiene el proyecto final de transformación y analítica de datos, estructurado de extremo a extremo utilizando un flujo moderno de datos (Modern Data Stack). El caso de negocio está enfocado en el sector del Retail de Lujo (Alta Joyería, Diamantes y Turmalinas Paraíba).

----------------------------------------------------------------------
JUSTIFICACIÓN DE LA ARQUITECTURA (Cumplimiento de Requisitos)
----------------------------------------------------------------------

1. Ingesta desde Origen de Datos por API (Punto 1 de la Pizarra):
   Se ha desarrollado e implementado un script automatizado en Python ('ingestor_api.py') que emula la conexión y consumo de un endpoint de API estructurado en formato JSON ('datos_api.json'). Este script sustituye cualquier inserción manual previa, garantizando un flujo limpio y directo hacia la base de datos PostgreSQL de almacenamiento ('postgresdb').

2. Modelado de Datos Relacional y dbt (Punto 2 de la Pizarra):
   Se han adaptado y modificado los archivos estructurados de consultas (.SQL) dentro del entorno dbt. Se ha diseñado un modelo analítico en estrella que limpia las transacciones en bruto del origen y las enriquece mediante cruces relacionales avanzados, abstrayendo la lógica de negocio en la tabla de hechos final: 'Fct Ventas Usuarios'.

3. Compilación e Infraestructura Docker (Punto 3 de la Pizarra):
   Todo el pipeline está contenerizado mediante Docker y coordinado con Docker Compose. Al ejecutar el comando de compilación, el sistema procesa los datos de la API de forma aislada, actualiza las tablas relacionales y expone el resultado final directamente al entorno analítico.

4. Consumo Analítico y Dashboard de Negocio:
   La tabla final optimizada es consumida desde Metabase, donde se han respondido preguntas de negocio críticas de manera visual:
   - Volumen de facturación total según categorías de producto de alta joyería.
   - Rendimiento e ingresos comerciales desglosados geográficamente por boutique de lujo (Madrid, Marbella, Mallorca).
   - Identificación y ticket medio de clientes VIP de la marca.

----------------------------------------------------------------------
INSTRUCCIONES PARA EJECUTAR EL PIPELINE
----------------------------------------------------------------------

Para replicar y compilar la tubería completa de datos, ejecute la siguiente secuencia de comandos en la terminal:

# Step 1: Levantar el entorno de contenedores (Postgres y Metabase)
docker compose up -d

# Step 2: Ejecutar el ingestor que consume los datos de la API simulada
docker run --rm -i --network=proyecto_default -v ~/proyecto:/app -w /app python:3.11-slim sh -c "pip install psycopg2-binary --quiet && python ingestor_api.py"

# Step 3: Compilar la transformación en la pipe con dbt
docker compose run --rm dbt run --profiles-dir /usr/app/dbt

======================================================================
