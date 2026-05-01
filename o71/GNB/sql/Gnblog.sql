-- to be included into gnbfa, or else made a separate sql
-- to be executed asn cs bt

--alter table min.tr_fa add (
--	log_id 		number(12,0));


drop table log_fa_detl
/
drop table log_fa
/

create table log_fa
(	change_type char(1),
   log_id  	 number(12,0),
	new_log_id 	 number(12,0),
   min_uid   number,
   min_udt   date,
   min_mid   varchar2(50),
   min_stat  varchar2(50),
   fa_ix     number(18,0),
   co_ix     number(18,0),
   site_ix   number(18,0),
   pb_ix     number(18,0),
   ref_no    varchar2(15),
   fa_date   date,
   narration varchar2(2000),
   notes     varchar2(500)
)
/
grant all on log_fa to min_user
/
create unique index log_fa_voucher_just_modified on log_fa( fa_ix, log_id )
/

create or replace trigger tr_fa_log_gen
after update or delete
on tr_fa
for each row
declare
  lv_change_type char(1);
begin
  if updating  then 
     lv_change_type := 'U';
  end if;
  if deleting  then 
     lv_change_type := 'D'; 
  end if;

  insert into log_fa
    ( change_type, log_id, new_log_id,
		min_uid, min_udt, min_mid, min_stat,
      fa_ix, co_ix, site_ix, pb_ix, ref_no, 
      fa_date, narration, notes )
  values
    ( lv_change_type, nvl(:old.log_id,0), :new.log_id,
		:old.min_uid, :old.min_udt, :old.min_mid, :old.min_stat,
      :old.fa_ix, :old.co_ix, :old.site_ix, :old.pb_ix, :old.ref_no, 
      :old.fa_date, :old.narration, :old.notes  );
  
end;
/


create table log_fa_detl
(  log_id     	number(12,0),
   fa_ix			number(18,0),
   fa_detl_ix	number(18,0),
   ac_ix			number(18,0),
   drcr			char,
   amt			number(18,2),
   narration	varchar2(2000),
   notes			varchar2(500),
   cq_no			varchar2(20),
   cq_clg_dt	date,
   adj_id		number(18,0),
   orig_adj_id number(18,0),
   print_summary 	varchar2(50),
   slno         	number(5,0)
)
/
grant all on log_fa_detl to min_user
/
create index log_fa_detl_i1 on log_fa_detl( fa_ix )
/

create or replace function
f_get_fa_log_id( 
	p_fa_ix in number)
return number
is
	w_log_id "MIN"."TR_FA_LOG"."LOG_ID"%TYPE;

begin

	select max( log_id )
			into w_log_id
		from "MIN"."TR_FA"
		where fa_ix = p_fa_ix;

	return w_log_id;
exception
when others
	then
	return null;
end ;
/
grant execute on f_get_fa_log_id to public
/


create or replace trigger tr_fa_detl_log_gen
after update or delete
on tr_fa_detl
for each row
begin
  
  insert into log_fa_detl
    ( log_id, fa_ix, fa_detl_ix, ac_ix, drcr, amt, 
      narration, notes, cq_no, cq_clg_dt, adj_id, 
      orig_adj_id, print_summary, slno )
  values
    ( nvl("MIN"."F_GET_FA_LOG_ID"( :old.fa_ix ), 0), :old.fa_ix, :old.fa_detl_ix, 
      :old.ac_ix, :old.drcr, :old.amt, 
      :old.narration, :old.notes, :old.cq_no, :old.cq_clg_dt, :old.adj_id, 
      :old.orig_adj_id, :old.print_summary, :old.slno );
end;
/


select * from sys.error$;




