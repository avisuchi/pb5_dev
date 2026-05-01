alter table min.df_qlty add ( freight_rbt_rate numeric(10,2))
;

//INSERT INTO minsys.min_const ( const_ix,const_user,const_name )
//VALUES ( 706022004000,'APPM','FREIGHT_RBT_FIX_YN' );

alter table min.df_qlty add ( stock_lot_disc numeric(10,2))
;
alter table min.tr_inv_item add ( stock_lot_disc_rate numeric(10,2))
;
alter table min.tr_inv_item add ( stock_lot_disc_amt numeric(10,2))
;
alter table min.df_permit add ( vehicle_no varchar(50),transporter varchar(500))
;