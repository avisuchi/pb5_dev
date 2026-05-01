/* 18.feb.00 */

/* change challan data transferring table to insert
   column to accept unconventionl flag value */

DROP TABLE "min"."xf_inv_chal" ;

CREATE TABLE "min"."xf_inv_chal"
        ("ledger_type" integer  ,
       "cono" integer  ,
       "lrno" varchar(20)  ,
       "lrdt" date  ,
       "memono" integer  ,
       "memodt" date  ,
       "itemcd" varchar(10)  ,
       "size1" numeric(8,2)  ,
       "size2" numeric(8,2)  ,
       "gsm" numeric(8,2)  ,
       "qty" numeric(10,2)  ,
       "despdt" date  ,
       "stno" integer  ,
       "lot_no" integer  ,
       "bales_from" integer  ,
       "bales_to" integer  ,
       "no_reams_per_bale" numeric(8,2)  ,
       "transp_name" varchar(50)  ,
       "net_amt" numeric(14,2)  ,
       "form" char(1)  ,
       "party_cd" varchar(4)  ,
       "ream_wt" numeric(10,3)  ,
       "unconv_flg" varchar(15),
       "inchal_ix" numeric(20,0)  ,
       "inchal_detl_ix" numeric(20,0)  ,
       "qlty_ix" numeric(20,0)  ,
       "acyear_ix" numeric(20,0)  ,
       "indent_detl_ix" numeric(20,0)  ,
       "cust_ix" numeric(20,0)  ,
       "qlty_from" varchar(15)  ,
       "qlty_group_ix" numeric(20,0)  );
 
/* add indicator/flag for conventional / unconventional 
   in df_qlty and set all current records to 'N' */

alter table min.df_qlty add unconv_flg varchar(15) ;

update min.df_qlty set unconv_flg = 'N' ;
 
commit ;

/* add column for ledger_Type in stax as 
   ledger type is stax dependent */ 

alter table min.df_st add ledger_type varchar(15) ;

alter table min.tr_opbl add ledger_type varchar(15) ;
