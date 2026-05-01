-- df_site replication 
--
drop trigger df_site_aiud
/
create or replace trigger df_site_AIUD
after insert or update or delete
on df_site
for each row
declare
  lv_change_type varchar2(15);
  ln_entry_ix    number(18,0);
begin
  if inserting then 
     lv_change_type := 'I'; 
     ln_entry_ix := :new.site_ix;
  end if;
  if updating  then 
     lv_change_type := 'U';
     ln_entry_ix := :new.site_ix; 
  end if;
  if deleting  then 
     lv_change_type := 'D'; 
     ln_entry_ix := :old.site_ix;
  end if;

  insert into xt_chg_log
    ( this_chg_ix, table_name,
      entry_ix, change_type )
  values
    ( seq_site.nextval, 'df_site',
      ln_entry_ix, lv_change_type  );
end;
/

-- df_co replication 
--
drop trigger df_co_aiud
/
create or replace trigger df_co_AIUD
after insert or update or delete
on df_co
for each row
declare
  lv_change_type varchar2(15);
  ln_entry_ix    number(18,0);
begin
  if inserting then 
     lv_change_type := 'I'; 
     ln_entry_ix := :new.co_ix;
  end if;
  if updating  then 
     lv_change_type := 'U';
     ln_entry_ix := :new.co_ix; 
  end if;
  if deleting  then 
     lv_change_type := 'D'; 
     ln_entry_ix := :old.co_ix;
  end if;

  insert into xt_chg_log
    ( this_chg_ix, table_name,
      entry_ix, change_type )
  values
    ( seq_site.nextval, 'df_co',
      ln_entry_ix, lv_change_type  );
end;
/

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

--
-- df_pb replication 
--
drop trigger df_pb_aiud
/
create or replace trigger df_pb_AIUD
after insert or update or delete
on df_pb
for each row
declare
  lv_change_type varchar2(15);
  ln_entry_ix    number(18,0);
begin
  if inserting then 
     lv_change_type := 'I'; 
     ln_entry_ix := :new.pb_ix;
  end if;
  if updating  then 
     lv_change_type := 'U';
     ln_entry_ix := :new.pb_ix; 
  end if;
  if deleting  then 
     lv_change_type := 'D'; 
     ln_entry_ix := :old.pb_ix;
  end if;

  insert into xt_chg_log
    ( this_chg_ix, table_name,
      entry_ix, change_type )
  values
    ( seq_site.nextval, 'df_pb',
      ln_entry_ix, lv_change_type  );
end;
/

-- df_item replication 
--
drop trigger df_item_aiud
/
create or replace trigger df_item_AIUD
after insert or update or delete
on df_item
for each row
declare
  lv_change_type varchar2(15);
  ln_entry_ix    number(18,0);
begin
  if inserting then 
     lv_change_type := 'I'; 
     ln_entry_ix := :new.item_ix;
  end if;
  if updating  then 
     lv_change_type := 'U';
     ln_entry_ix := :new.item_ix; 
  end if;
  if deleting  then 
     lv_change_type := 'D'; 
     ln_entry_ix := :old.item_ix;
  end if;

  insert into xt_chg_log
    ( this_chg_ix, table_name,
      entry_ix, change_type )
  values
    ( seq_site.nextval, 'df_item',
      ln_entry_ix, lv_change_type  );
end;
/

-- df_pt_stax replication 
--
drop trigger df_pt_stax_aiud
/
create or replace trigger df_pt_stax_AIUD
after insert or update or delete
on df_pt_stax
for each row
declare
  lv_change_type varchar2(15);
  ln_entry_ix    number(18,0);
begin
  if inserting then 
     lv_change_type := 'I'; 
     ln_entry_ix := :new.stax_ix;
  end if;
  if updating  then 
     lv_change_type := 'U';
     ln_entry_ix := :new.stax_ix; 
  end if;
  if deleting  then 
     lv_change_type := 'D'; 
     ln_entry_ix := :old.stax_ix;
  end if;

  insert into xt_chg_log
    ( this_chg_ix, table_name,
      entry_ix, change_type )
  values
    ( seq_site.nextval, 'df_pt_stax',
      ln_entry_ix, lv_change_type  );
end;
/

-- df_pt_cust replication 
--
drop trigger df_pt_cust_aiud
/
create or replace trigger df_pt_cust_AIUD
after insert or update or delete
on df_pt_cust
for each row
declare
  lv_change_type varchar2(15);
  ln_entry_ix    number(18,0);
begin
  if inserting then 
     lv_change_type := 'I'; 
     ln_entry_ix := :new.cust_ix;
  end if;
  if updating  then 
     lv_change_type := 'U';
     ln_entry_ix := :new.cust_ix; 
  end if;
  if deleting  then 
     lv_change_type := 'D'; 
     ln_entry_ix := :old.cust_ix;
  end if;

  insert into xt_chg_log
    ( this_chg_ix, table_name,
      entry_ix, change_type )
  values
    ( seq_site.nextval, 'df_pt_cust',
      ln_entry_ix, lv_change_type  );
end;
/

-- df_pt_sp_rt replication 
--
drop trigger df_pt_sp_rt_aiud
/
create or replace trigger df_pt_sp_rt_AIUD
after insert or update or delete
on df_pt_sp_rt
for each row
declare
  lv_change_type varchar2(15);
  ln_entry_ix    number(18,0);
begin
  if inserting then 
     lv_change_type := 'I'; 
     ln_entry_ix := :new.sp_rt_ix;
  end if;
  if updating  then 
     lv_change_type := 'U';
     ln_entry_ix := :new.sp_rt_ix; 
  end if;
  if deleting  then 
     lv_change_type := 'D'; 
     ln_entry_ix := :old.sp_rt_ix;
  end if;

  insert into xt_chg_log
    ( this_chg_ix, table_name,
      entry_ix, change_type )
  values
    ( seq_site.nextval, 'df_pt_sp_rt',
      ln_entry_ix, lv_change_type  );
end;
/

