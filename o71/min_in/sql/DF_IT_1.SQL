drop table df_godown
/
Create table df_godown                       /* Godown Master */
( min_uid      number        default UID,   
  min_udt      date          default SYSDATE,
  min_mid      varchar2(50),
  min_stat     varchar2(50),
  godown_ix    number(18,0)  constraint df_godown_PK primary key,  
  godown_code  char(15),
  godown_title varchar2(50)  not null
)
/
grant all on df_godown to min_user
/


drop table df_item
/
Create table df_item                       /* Item Master */
( min_uid      number        default UID,   
  min_udt      date          default SYSDATE,
  min_mid      varchar2(50),
  min_stat     varchar2(50),
  item_ix      number(18,0)  constraint df_it_PK primary key,  
  item_cd      char(15)      constraint item_cd_upper_case 
                              check( item_cd = upper( item_cd ) ),
  item_title   varchar2(50)  not null,
  item_uom     varchar2(10),               /* Unit of Measurement */
  item_type    varchar2(10),               /* Undecided at present */
  notes        varchar2(500),
  max_st_level	number(18,3),
  min_st_level	number(18,3),
  rod_level	number(18,3),
  eco_ord_qnty	number(18,3)
)
/
grant all on df_item to min_user
/

drop table ti_itld
/
create table ti_itld                    /* Internal use table for 
                                           rapid calculation of stocks
					   and ledger */
( min_uid   number(18,0)  default UID,   
  min_udt   date          default SYSDATE,
  min_mid   varchar2(50),
  min_stat  varchar2(50),
  itld_ix   number(18,0)  constraint ti_itld_PK primary key,
  site_ix   number(18,0)  not null constraint ti_itld_f1
                           references df_site( site_ix ),
  co_ix     number(18,0)  not null constraint ti_itld_f2
                           references df_co( co_ix ),
  pb_ix     number(18,0)  not null constraint ti_itld_f3
                           references df_pb( pb_ix ),
  itld_dt   date          not null,
  item_ix   number(18,0)  not null constraint ti_itld_F4
                           references df_item( item_ix ),
  ref_no    varchar2(15),
  ref_ix    number(18,0),
  qnty	    number(18,4),
  rate      number(12,2),
  value	    number(12,2),
  inv_rate  number(12,2), /* for inventory valuation */
  inv_value number(12,2), /* -do-*/
  narration varchar2(500),
  godown_ix	constraint ti_itld_F5
                           references df_godown( godown_ix ),
  ref_itld_ix	number(18,0),
  lifo_value		number(12,2),
  fifo_value		number(12,2)
)
/
grant all on ti_itld to min_user
/
