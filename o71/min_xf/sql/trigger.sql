create or replace trigger <table_name_AIUD>
after insert or update or delete
on <table_name>
for each row
declare
  lv_change_type varchar2(15);
  ln_entry_ix    number(18,0);
  ln_orig_site_ix	number(18,0);
  ln_orig_entry_ix number(18,0);
  ln_rc				 number(5,0);
begin
  if inserting then 
     lv_change_type := 'I'; 
     ln_entry_ix := :new.<pk_column_name>;
  end if;
  if updating  then 
     lv_change_type := 'U';
     ln_entry_ix := :new.<pk_column_name>; 
  end if;
  if deleting  then 
     lv_change_type := 'D'; 
     ln_entry_ix := :old.<pk_column_name>;
  end if;

  ln_rc := "MIN"."F_GET_ENTRY_ORIG"( ln_orig_site_ix, ln_orig_entry_ix );

  insert into xt_chg_log
    ( this_chg_ix, table_name,
      entry_ix, change_type,
		orig_site_ix, orig_entry_ix )
  values
    ( seq_site.nextval, '<table_name>',
      ln_entry_ix, lv_change_type,
		ln_orig_site_ix, ln_orig_entry_ix  );
end;
/
--
--   the following trigger serves only as a sample, 
--     *_DO NOT_* create the following trigger
--     instead use the above trigger template
--     to contruct a trigger for each table to be
--     replicated. store triggers constructed
--     in the applications directory
--
create or replace trigger df_ac_aiud
after insert or update or delete
on df_ac
for each row
declare
  lv_change_type varchar2(15);
  ln_entry_ix    number(18,0);
  ln_orig_site_ix	number(18,0);
  ln_orig_entry_ix number(18,0);
  ln_rc				 number(5,0);
begin
  if inserting then 
     lv_change_type := 'I'; 
     ln_entry_ix := :new.ac_ix;
  end if;
  if updating  then 
     lv_change_type := 'U';
     ln_entry_ix := :new.ac_ix; 
  end if;
  if deleting  then 
     lv_change_type := 'D'; 
     ln_entry_ix := :old.ac_ix;
  end if;

  ln_rc := "MIN"."F_GET_ENTRY_ORIG"( ln_orig_site_ix, ln_orig_entry_ix );

  insert into xt_chg_log
    ( this_chg_ix, table_name,
      entry_ix, change_type,
		orig_site_ix, orig_entry_ix )
  values
    ( seq_site.nextval, 'DF_AC',
      ln_entry_ix, lv_change_type,
		ln_orig_site_ix, ln_orig_entry_ix  );
end;
/
-- 
-- tables to be transferred to other site
-- one entry for each table to be transferred to each site
-- entries unique to each site,
-- not likely to be replicable
--
