/*
Autor: Amin Chavarria
Desc: Borra registros duplicados de oracle
*/

DELETE /*+ append nologging */ 
FROM
     schema.table_name a
WHERE
  a.rowid >
   ANY (
     SELECT
        b.rowid
     FROM
         schema.table_name b
     WHERE   
        a.column1_name_pk = b.column1_name_pk and a.column2_name_pk = b.column2_name_pk);