
drop table ti_itld ;
 
create table ti_itld
(
    min_uid             varchar(50)           not null
        default current user,
    min_mid             varchar(50)                   ,
    min_stat            varchar(50)                   ,
    itld_ix             numeric(18)           not null,
    site_ix             numeric(18)           not null,
    co_ix               numeric(18)           not null,
    pb_ix               numeric(18)                   ,
    itld_dt             date                  not null,
    item_ix             numeric(18)           not null,
    ref_no              varchar(50)                   ,
    ref_ix              numeric(18)                   ,
    qnty                numeric(20,4)         not null,
    rate                numeric(20,2)         not null,
    value               numeric(20,2)         not null,
    inv_rate            numeric(20,2)                 ,
    inv_value           numeric(20,2)                 ,
    narration           varchar(500)                  ,
    godown_ix           numeric(18)                   ,
    primary key (itld_ix)
);


alter table ti_itld
    add foreign key co (co_ix)
       references min.df_co (co_ix);
