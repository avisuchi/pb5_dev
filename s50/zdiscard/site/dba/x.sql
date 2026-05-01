Comparing files merge_02.sql and merge_03.sql
****** merge_02.sql
update min.ti_py_pay
        set pc_ix = pc_ix           + 10000000000
 
****** merge_03.sql
update min.ti_py_pay
        set pc_ix = pc_ix           + 10000000000,
       att_ix = att_ix         +  10000000000
 
******

****** merge_02.sql
       fa_ix = fa_ix + 10000000000
      

 ;
commit ;
****** merge_03.sql
       fa_ix = fa_ix + 10000000000
     
;
commit ;
******


