//drop table min.tr_purch_detl ;

//drop table min.tr_purch ;

//drop table min.tr_order_detl ;

//drop table min.tr_order ;

//drop table min.df_st ;

drop table min.df_holi ;


CREATE TABLE "min"."df_holi"
               ("holi_ix" numeric(18,0) NOT NULL ,
              "holi_dt" date NOT NULL ,
              "holi_detl" varchar(50)
       , PRIMARY KEY ("holi_ix"));
 
CREATE UNIQUE INDEX "df_holi unique (holi_dt)"
        ON "min"."df_holi"
        ("holi_dt" );

grant all on min.df_holi to min_user ;

CREATE TABLE "min"."df_st"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "st_ix" numeric(18,0) NOT NULL ,
              "st_title" varchar(50) NOT NULL ,
              "st_rate" numeric(10,2)  ,
              "st_sc_rate" numeric(10,2)  ,
              "st_catg" varchar(15)  ,
              "st_decl_form_no" varchar(50)  ,
              "prn_no" numeric(1,0) NOT NULL
       , PRIMARY KEY ("st_ix"));
 
CREATE UNIQUE INDEX "df_st unique (st_title)"
        ON "min"."df_st"
        ("st_title" );

grant all on min.df_st to min_user ;

create table min.tr_order
           ( min_uid              varchar(50) NOT NULL DEFAULT current user  ,
             min_mid              varchar(50)  ,
             min_stat             varchar(50)  ,
             order_ix             numeric(18,0) NOT NULL ,
             co_ix                numeric(18,0) NOT NULL ,
             suppl_ix             numeric(18,0) NOT NULL ,
             acyear_ix            numeric(18,0)  ,
             docno                varchar(15)  ,
             docdt                date  ,
             suppl_docno          varchar(15)  ,
             suppl_docdt          date  ,
             othr_condition       varchar(500)  ,
             notes                varchar(500)  ,
             PRIMARY KEY (order_ix)  ,
             FOREIGN KEY company_ix (co_ix) 
             REFERENCES min.df_co ON DELETE  RESTRICT  ,  
             FOREIGN KEY supplier_ix (suppl_ix) 
             REFERENCES min.df_ac ON DELETE  RESTRICT  ,
             FOREIGN KEY acyear_ix (acyear_ix) 
             REFERENCES min.df_acyear ON DELETE  RESTRICT  
           ) ;

grant all on min.tr_order to min_user ;

create table min.tr_order_detl
           ( order_ix             numeric(18,0) NOT NULL ,
             order_detl_ix        numeric(18,0) NOT NULL ,
             slno                 numeric(18,0) NOT NULL ,
             qlty_ix              numeric(18,0) NOT NULL ,
             no_of_ream           numeric(18,3)  ,
             no_of_bale           numeric(18,3)  ,
             qnty                 numeric(18,3)  ,
             rate                 numeric(18,2)  ,
             dely_date            date  ,
             completed_yn         varchar(1)  ,
             PRIMARY KEY (order_detl_ix)   ,
             FOREIGN KEY ord_ix (order_ix) 
             REFERENCES min.tr_order ON DELETE  RESTRICT   ,
             FOREIGN KEY quality_ix (qlty_ix) 
             REFERENCES min.df_qlty ON DELETE  RESTRICT  
           ) ;

grant all on min.tr_order_detl to min_user ;

create table min.tr_purch
           ( min_uid              varchar(50) NOT NULL DEFAULT current user  ,
             min_mid              varchar(50)  ,
             min_stat             varchar(50)  ,
             purch_ix             numeric(18,0) NOT NULL ,
             co_ix                numeric(18,0) NOT NULL ,
             suppl_ix             numeric(18,0) NOT NULL ,
             acyear_ix            numeric(18,0)  ,
             docno                varchar(15)  ,
             docdt                date  ,
             suppl_docno          varchar(15)  ,
             suppl_docdt          date  ,
             recvd_date           date  ,
             godown_ix            numeric(18,0)  ,
             oct_rate             numeric(18,2)  ,
             oct_amt              numeric(18,2)  ,
             cd_rate              numeric(18,2)  ,
             cd_amt               numeric(18,2)  ,
             inc_rate             numeric(18,2)  ,
             inc_amt              numeric(18,2)  ,
             st_ix                numeric(18,0)  , 
             st_rate              numeric(18,2)  ,
             st_amt               numeric(18,2)  ,
             st_sc_rate           numeric(18,2)  ,
             st_sc_amt            numeric(18,2)  ,
             gr_amt               numeric(18,2)  ,
             ro_amt               numeric(18,2)  ,
             net_amt              numeric(18,2)  ,
             fa_ix                numeric(18,0)  ,
             notes                varchar(500)  ,
             PRIMARY KEY (purch_ix)  ,
             FOREIGN KEY company_ix (co_ix) 
             REFERENCES min.df_co ON DELETE  RESTRICT  , 
             FOREIGN KEY supplier_ix (suppl_ix) 
             REFERENCES min.df_ac ON DELETE  RESTRICT  ,
             FOREIGN KEY acyear_ix (acyear_ix) 
             REFERENCES min.df_acyear ON DELETE  RESTRICT  ,
             FOREIGN KEY godown_ix (godown_ix) 
             REFERENCES min.df_godown ON DELETE  RESTRICT  ,
             FOREIGN KEY stax_ix (st_ix) 
             REFERENCES min.df_st ON DELETE  RESTRICT
           ) ;
            
grant all on min.tr_purch to min_user ;

create table min.tr_purch_detl
           ( purch_ix             numeric(18,0) NOT NULL ,
             purch_detl_ix        numeric(18,0) NOT NULL ,
             slno                 numeric(18,0) NOT NULL ,
             qlty_ix              numeric(18,0) NOT NULL ,
             no_of_ream           numeric(18,3)  ,
             no_of_bale           numeric(18,3)  ,
             qnty                 numeric(18,3)  ,
             rate                 numeric(18,2)  ,
             amt                  numeric(18,2)  ,
             adj_amt              numeric(18,2)  ,
             spl_disc_rate        numeric(18,2)  ,
             spl_disc_amt         numeric(18,2)  ,
             matl_value           numeric(18,2)  ,             
             order_detl_ix        numeric(18,0)  ,
             lotno                varchar(20)  ,
             orig_qnty            numeric(18,3)  ,
             itld_ix              numeric(18,0)  ,
             PRIMARY KEY (purch_detl_ix)  ,
             FOREIGN KEY purchase_ix (purch_ix) 
             REFERENCES min.tr_purch ON DELETE  RESTRICT  ,
             FOREIGN KEY quality_ix (qlty_ix) 
             REFERENCES min.df_qlty ON DELETE  RESTRICT  ,
             FOREIGN KEY ord_detl_ix (order_detl_ix) 
             REFERENCES min.tr_order_detl ON DELETE  RESTRICT     
           ) ;

grant all on min.tr_purch_detl to min_user ;



