-- redo menu

create table menu
( menu_ix        number(18,0) constraint menu_PK primary key,
  parent_menu_ix number(18,0) constraint menu_f1
                                references menu( menu_ix ),
  item		 varchar2(50),
  description 	 varchar2(50),
  window	 varchar2(50),
  parm		 varchar2(50),
  appl_id        varchar2(50)
)
/
grant select on menu to min_user
/
insert into menu ( menu_ix, item, description ) values( seq_site.nextval, 'INTERNAL', 'Internal' )
/
commit
/
insert into menu values( seq_site.nextval , null, 'INTERNAL', 'Menu Update', '', 'w_menu_up_1', '' )
/
commit
/

