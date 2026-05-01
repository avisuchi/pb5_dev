-- df_ac replication 
--
drop trigger df_ac_aiud
/
create or replace trigger df_ac_AIUD
after insert or update or delete
on df_ac
for each row
declare
  lv_change_type varchar2(15);
  ln_entry_ix    number(18,0);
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

  insert into xt_chg_log
    ( this_chg_ix, table_name,
      entry_ix, change_type )
  values
    ( seq_site.nextval, 'df_ac',
      ln_entry_ix, lv_change_type  );
end;
/

-- tr_fa replication 
--
drop trigger tr_fa_aiud
/
create or replace trigger tr_fa_AIUD
after insert or update or delete
on tr_fa
for each row
declare
  lv_change_type varchar2(15);
  ln_entry_ix    number(18,0);
begin
  if inserting then 
     lv_change_type := 'I'; 
     ln_entry_ix := :new.fa_ix;
  end if;
  if updating  then 
     lv_change_type := 'U';
     ln_entry_ix := :new.fa_ix; 
  end if;
  if deleting  then 
     lv_change_type := 'D'; 
     ln_entry_ix := :old.fa_ix;
  end if;

  insert into xt_chg_log
    ( this_chg_ix, table_name,
      entry_ix, change_type )
  values
    ( seq_site.nextval, 'tr_fa',
      ln_entry_ix, lv_change_type  );
end;
/

-- tr_fa replication 
--
drop trigger tr_fa_detl_aiud
/
create or replace trigger tr_fa_detl_AIUD
after insert or update or delete
on tr_fa_detl
for each row
declare
  lv_change_type varchar2(15);
  ln_entry_ix    number(18,0);
begin
  if inserting then 
     lv_change_type := 'I'; 
     ln_entry_ix := :new.fa_detl_ix;
  end if;
  if updating  then 
     lv_change_type := 'U';
     ln_entry_ix := :new.fa_detl_ix; 
  end if;
  if deleting  then 
     lv_change_type := 'D'; 
     ln_entry_ix := :old.fa_detl_ix;
  end if;

  insert into xt_chg_log
    ( this_chg_ix, table_name,
      entry_ix, change_type )
  values
    ( seq_site.nextval, 'tr_fa_detl',
      ln_entry_ix, lv_change_type  );
end;
/

-- tr_fa replication 
--
drop trigger tr_pt_spbl_aiud
/
create or replace trigger tr_pt_spbl_AIUD
after insert or update or delete
on tr_pt_spbl_detl
for each row
declare
  lv_change_type varchar2(15);
  ln_entry_ix    number(18,0);
begin
  if inserting then 
     lv_change_type := 'I'; 
     ln_entry_ix := :new.spbl_ix;
  end if;
  if updating  then 
     lv_change_type := 'U';
     ln_entry_ix := :new.spbl_ix; 
  end if;
  if deleting  then 
     lv_change_type := 'D'; 
     ln_entry_ix := :old.spbl_ix;
  end if;

  insert into xt_chg_log
    ( this_chg_ix, table_name,
      entry_ix, change_type )
  values
    ( seq_site.nextval, 'tr_pt_spbl',
      ln_entry_ix, lv_change_type  );
end;
/

-- tr_pt_spbl_detl replication 
--
drop trigger tr_pt_spbl_detl_aiud
/
create or replace trigger tr_pt_spbl_detl_AIUD
after insert or update or delete
on tr_pt_spbl
for each row
declare
  lv_change_type varchar2(15);
  ln_entry_ix    number(18,0);
begin
  if inserting then 
     lv_change_type := 'I'; 
     ln_entry_ix := :new.spbl_detl_ix;
  end if;
  if updating  then 
     lv_change_type := 'U';
     ln_entry_ix := :new.spbl_detl_ix; 
  end if;
  if deleting  then 
     lv_change_type := 'D'; 
     ln_entry_ix := :old.spbl_detl_ix;
  end if;

  insert into xt_chg_log
    ( this_chg_ix, table_name,
      entry_ix, change_type )
  values
    ( seq_site.nextval, 'tr_pt_spbl_detl',
      ln_entry_ix, lv_change_type  );
end;
/

