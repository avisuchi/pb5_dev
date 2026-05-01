insert into min.menu (menu_ix, parent_menu_ix, item, window)	
values
(99999998,526000000001, 'Room Rate & List Rate Report', 'w_rm_rt_list_rt_rpt')
;

insert into min.menu (menu_ix, parent_menu_ix, item, window)	
values
(99999999,526000000001, 'Charge Type Register', 'w_chrg_reg_2')
;

insert into min.min_rights (rights_ix, user_ix, menu_ix, rights)
        values (
        100,
        (select user_id from sys.sysuserperms where lower(user_name) = 'manish'),
         99999998,
        'RIMDG');
insert into min.min_rights (rights_ix, user_ix, menu_ix, rights)
        values (
        101,
        (select user_id from sys.sysuserperms where lower(user_name) = 'manish'),
         99999999,
        'RIMDG');
