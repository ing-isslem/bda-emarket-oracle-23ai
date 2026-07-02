NOTE: Credentials were replaced with placeholders for public repository safety.
agreagar a archivo tnsnames

cd $ORACLE_HOME/network/admin
nano tnsnames.ora 

---------------------------------------------

FREE_BDA_H_PROY_SHARED =
  (DESCRIPTION =
    (ADDRESS_LIST =
      (ADDRESS = (PROTOCOL = TCP)(HOST = h-jlg-proy-final.fi.unam)(PORT = 1521))
    )
    (CONNECT_DATA =
      (SERVICE_NAME = free.fi.unam)
      (SERVER = SHARED)
    )
  )

PDB_PRODUCTOS_SHARED =
  (DESCRIPTION =
    (ADDRESS_LIST =
      (ADDRESS = (PROTOCOL = TCP)(HOST = h-jlg-proy-final.fi.unam)(PORT = 1521))
    )
    (CONNECT_DATA =
      (SERVICE_NAME = pdb_productos.fi.unam)
      (SERVER = SHARED)
    )
  )

PDB_COMPRAS_SHARED=
  (DESCRIPTION =
    (ADDRESS = (PROTOCOL = TCP)(HOST = h-jlg-proy-final.fi.unam)(PORT = 1521))
    (CONNECT_DATA =
      (SERVER = SHARED)
      (SERVICE_NAME = pdb_compras.fi.unam)
    )
  )


PDB_PRODUCTOS_POOLED =
  (DESCRIPTION =
    (ADDRESS_LIST =
      (ADDRESS = (PROTOCOL = TCP)(HOST = h-jlg-proy-final.fi.unam)(PORT = 1521))
    )
    (CONNECT_DATA =
      (SERVICE_NAME = pdb_productos.fi.unam)
      (SERVER = POOLED)
    )
  )

PDB_COMPRAS_POOLED =
  (DESCRIPTION =
    (ADDRESS_LIST =
      (ADDRESS = (PROTOCOL = TCP)(HOST = h-jlg-proy-final.fi.unam)(PORT = 1521))
    )
    (CONNECT_DATA =
      (SERVICE_NAME = pdb_compras.fi.unam)
      (SERVER = POOLED)
    )
  )

----------------------------------------

Si quieres activar el pool de conexiones ejecutar el script de conexiones



Para conectarte emplear las isntrucciones:

Dedicado:
connect sys/&SYS_PASSWORD@FREE_BDA_H_PROY as sysdba;
connect sys/&SYS_PASSWORD@PDB_PRODUCTOS as sysdba;
connect sys/&SYS_PASSWORD@PDB_COMPRAS as sysdba;

Shared:
connect sys/&SYS_PASSWORD@FREE_BDA_H_PROY_SHARED as sysdba;
connect sys/&SYS_PASSWORD@PDB_PRODUCTOS_SHARED as sysdba;
connect sys/&SYS_PASSWORD@PDB_COMPRAS_SHARED as sysdba;

Pooled:
connect sys/&SYS_PASSWORD@PDB_PRODUCTOS_POOLED as sysdba;
connect sys/&SYS_PASSWORD@PDB_COMPRAS_POOLED as sysdba;

​

