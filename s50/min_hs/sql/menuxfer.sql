update menu_bkup set menu_ix = number(*) ;

update min.menu_bkup
set parent_menu_ix =
( select menu_ix
    from min.menu_bkup m
   where m.menu_id = menu_bkup.parent_menu_id ) ;

insert into min.menu
select menu_ix, parent_menu_ix, item, description, window, parm, null  from min.menu_bkup ;