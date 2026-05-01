drop table  min.tmp_pend_ord ;

create global   temporary  table min.tmp_pend_ord
(itrn_qnty_1 numeric (18,0) ,
 itrn_qnty_2 numeric (18,0) ,
 itrn_qnty_3 numeric (18,0) ,   
 itrn_qnty_4  numeric (18,0) , 
 itrn_qnty_5 numeric (18,0) ,
 itrn_qnty_6 numeric (18,0) ,   
 itrn_qnty_7  numeric (18,0) , 
 itrn_qnty_8 numeric (18,0) ,
 itrn_qnty_9 numeric (18,0) ,   
 itrn_qnty_10  numeric (18,0) , 
 itrn_qnty_11 numeric (18,0) ,
 itrn_qnty_12 numeric (18,0) ,   
 itrn_qnty_13  numeric (18,0) , 
 itrn_qnty_14 numeric (18,0) ,
 itrn_qnty_15 numeric (18,0) ,
 ord_ix  		numeric (18,0) ,
 color_ix   	numeric (18,0) );

CREATE  INDEX "ord_ix"
        ON "min"."tmp_pend_ord"
        ("ord_ix" );

 
CREATE  INDEX "color_ix"
        ON "min"."tmp_pend_ord"
        ("color_ix" );


