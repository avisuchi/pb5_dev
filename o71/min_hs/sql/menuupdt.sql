-- changing the menu table in Oracle installations
-- from old to new IX based design
-- create a copy of existing menu
create table menu_bk as select * from menu 
/
-- add new columns in backup of menu
alter table menu_bk add
  ( menu_ix number(18, 0),
  parent_menu_ix number(18,0) ) 
/
-- insert ix values in backup of menu
update menu_bk set menu_ix = seq_site.nextval
/
commit 
/
-- insert parent ix values in backup of menu
update menu_bk c
  set parent_menu_ix =
    ( select menu_ix
        from menu_bk m
       where m.menu_id = c.parent_menu_id )
/
commit
/
-- drop & create new menu table
drop table menu
/
create table menu
  ( menu_ix        number(18,0) constraint menu_PK primary key,
    parent_menu_ix number(18,0) constraint menu_f1
                                  references menu( menu_ix ),
    item   varchar2(50),
    description   varchar2(50),
    window  varchar2(50),
    parm   varchar2(50),
    appl_id        varchar2(50)
  )
/
grant select on menu to min_user
/
-- insert rows in menu from backup
 insert into menu 
 select menu_ix,
 parent_menu_ix, item, "DESC",
 window, parm, null from menu_bk ;
/
commit
/
