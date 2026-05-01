drop TABLE min.tr_purch_subdetl ;

CREATE TABLE min.tr_purch_subdetl
        (purch_subdetl_ix numeric(20,0) NOT NULL,
       purch_detl_ix numeric(20,0) NOT NULL,
       purch_ix numeric(20,0) NOT NULL,
       slno numeric(7,0) ,
       item_ix numeric(20,0) ,
       item_ty varchar(20) ,
       item_ty_ix numeric(20,0) ,
       item_desc varchar(2000) ,
       item_uom varchar(20) ,
       item_nos numeric(7,0) ,
       qnty numeric(14,4) ,
       weight numeric(14,4) ,
       narr varchar(500) );
 grant all on min.tr_purch_subdetl to min_user;
