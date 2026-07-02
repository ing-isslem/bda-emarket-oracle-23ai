NOTE: Credentials were replaced with placeholders for public repository safety.
--para carga de datos, deja todos los scripts del zip donde 
--prefieras pero deben estar en la misma carpeta, se tienen scripts --de 1 al 20, además de 2 scripts "00" que son los que realizan toda --la acción de ejecutar los otros 20. 

--NECESITARÁS SQL DEVELOPER PARA VISUALIZAR BIEN LOS RESULTADOS, CONFIGURALO SEGUN EL MANUAL: https://drive.google.com/drive/folders/12DeEuW7qypSYhk5vU7uOMwoxwCJ0CITN?dmr=1&ec=wgc-drive-hero-goto

-- si ya lo tenías instalado, según yo debería ser facil hacer la conexión a las pdb por haber configurado el tnsnames.ora, cualquier cosa en el manual viene explicado bien lo que necesitas.

--PARA CARGA DE DATOS EN PDB_PRODUCTOS
ubicate en la carpeta donde estén los scripts

-- login (si te da problema el login, hazlo desde el usuario ordinario)

sqlplus usr_productos/&PRODUCTOS_PASSWORD@pdb_productos
start s-00-master-productos.sql

-- puede tardar un poquito por algunos loops, pero no debería pasar de algunos minutos, igual con el de compras

--PARA CARGA DE DATOS EN PDB_COMPRAS
sqlplus usr_compras/&COMPRAS_PASSWORD@pdb_compras
start s-00-master-compras.sql

--no debería haber problema, lo probé para no tener ningún error, en caso de cualquier error me preguntas

--puedes visualizar en sql developer para confirmar los cambios con:

select * FROM nombredelatabla;

--ejemplos en pdb productos
select * from producto;
select * from usuario; --no se generan nombres reales, pero no creo que haya problema, al final los datos son los mismos sean nombres reales o no

-- ejemplos en pdb compras
select * from banco;
select * from factura;
select * from orden_compra;

--debería estar todo bien hasta este punto, los blobs se cargaron como empty blobs, se hace la carga después

--CARGA BLOBS (simulados)
ejecuta el script s-00-maestro-blobs.sql

--verifica consumo
SELECT
    tablespace_name,
    ROUND(SUM(bytes)/1024/1024,2) AS size_mb
FROM dba_data_files
WHERE tablespace_name = 'PRODUCTOS_C2_LOB_TBS'
GROUP BY tablespace_name;






