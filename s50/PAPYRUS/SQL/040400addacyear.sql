alter table min.tr_chal_inv add(acyear_ix numeric(18,0));
update min.tr_chal_inv a
set acyear_ix = 
(select acyear_ix 
                from   min.df_acyear 
                where  a.chal_dt between from_dt and to_dt) 
where acyear_ix is null ;

commit ;

update min.tr_purch a
set acyear_ix = 
(select acyear_ix 
                from   min.df_acyear 
                where  a.docdt between from_dt and to_dt) 
where acyear_ix is null ;

commit ;
alter table min.tr_crnt add(itld_ix numeric (18,0));
alter table min.tr_drnt add(itld_ix numeric (18,0));