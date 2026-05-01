////insert into min.menu (menu_ix, parent_menu_ix, item, window)	
////values
////(1000001, null, 'CENVAT System', null)
////;
////
////commit ;
////
////insert into min.menu (menu_ix, parent_menu_ix, item, window)	
////values
////(1000002, 1000001, 'Document Type Information', 'w_df_doc_1')
////;
////
////commit ;
////
////insert into min.menu (menu_ix, parent_menu_ix, item, window)	
////values
////(1000003, 1000001, 'Opening Balance (For CENVAT)', 'w_tr_cenvat_opbal_1')
////;
////
////commit ;
////
////insert into min.menu (menu_ix, parent_menu_ix, item, window)	
////values
////(1000004, 1000001, 'CENVAT Details', 'w_tr_cenvat_1')
////;
////
////commit ;
////
////insert into min.menu (menu_ix, parent_menu_ix, item, window)	
////values
////(1000005, 1000001, 'CENVAT Register', 'w_cenvat_reg')
////;
////
////commit ;
////
////
//////========================================================			
////

insert into min.menu (menu_ix, parent_menu_ix, item, window)	
values
(1000006, 1000001, 'RG-23A ( Inputs )', 'w_cen_repo_rg23a')
;

commit ;

insert into min.menu (menu_ix, parent_menu_ix, item, window)	
values
(1000007, 1000001, 'RG-23C ( Capital Goods )', 'w_cen_repo_rg23c')
;

commit ;

insert into min.menu (menu_ix, parent_menu_ix, item, window)	
values
(1000008, 1000000005, 'Dispatch Register ( Machine wise )', 'w_disp_reg_mcwise')
;

commit ;

