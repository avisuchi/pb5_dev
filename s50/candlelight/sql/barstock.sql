//drop table min.df_inv_item_detl
//;
//create table min.df_inv_item_detl
//(
// inv_item_ix		numeric(18,0),
// inv_item_detl_ix numeric(18,0),
// slno					numeric(5,0),
// comp_slno			numeric(5,0), 
// raw_item_ix		numeric(18,0),
// raw_qnty			numeric(11,4),
// post_flg			char(1),
// notes				varchar(500),
// primary key (inv_item_detl_ix),
// foreign key (inv_item_ix) references min.df_inv_item(item_ix),
// foreign key (raw_item_ix) references min.df_item(item_ix)
//)
//;
//
//alter table min.tr_bill_detl add
//(comp_slno			numeric(5,0));
//
//alter table min.tr_void_bill_detl add
//(comp_slno			numeric(5,0));
//
//alter table min.tmp_bill add
//(comp_slno			numeric(5,0));





//
//alter table min.df_item_rate add
//(rest_sec_ix		numeric(18,0),
// foreign key (rest_sec_ix) references min.df_pos(pos_ix));