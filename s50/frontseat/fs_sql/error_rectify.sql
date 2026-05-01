//select * from min.tr_fa f left outer join min.tr_gnb_v_vhbl v on f.fa_ix = v.fa_ix 
//where f.min_mid = 'd_tr_gnb_v_vhbl_1'
//and fa_date <= '2007-03-31'
//and v.fa_ix is null;


/*select * from min.tr_fa_detl fd,min.tr_fa f
where drcr = 'D' and f.fa_ix = fd.fa_ix and
fd.fa_ix in(7005211181,
7005211197,
7005093905,
7005093915,
7005093946, 
7005093959,
7005095611,
7005104983,
7005105623,
7005113043,
7005113054,
7005113061,
7005113068,
7005113075,
7005169343,
7005169350,
7005176407,
7005194843,
7005194850,
7005194927,
7005198469,
7005198476,
7005198523,
7005198530,
7005203083,
7005203090,
7005203097,
7005203116,
7005203163,
7005203170,
7005203177,
7005203209,
7005203216,
7005203248,
7005203255,
7005211023,
7005211032,
7005211039,
7005211066,
7005211073,
7005211080,
7005211147,
7005211154,
7005211190,
7005211224
);*/

/*delete from min.tr_fa
where fa_ix in (7005211181,
7005211197,
7005093905,
7005093915,
7005093946,
7005093959,
7005095611,
7005104983,
7005105623,
7005113043,
7005113054,
7005113061,
7005113068,
7005113075,
7005169343,
7005169350,
7005176407,
7005194843,
7005194850,
7005194927,
7005198469,
7005198476,
7005198523,
7005198530,
7005203083,
7005203090,
7005203097,
7005203116,
7005203163,
7005203170,
7005203177,
7005203209,
7005203216,
7005203248,
7005203255,
7005211023,
7005211032,
7005211039,
7005211066,
7005211073,
7005211080,
7005211147,
7005211154,
7005211190,
7005211224);*/

//commit ;

delete from min.df_item
where item_ix in(
select f.item_ix  from min.df_item f left outer join min.ti_itld v on f.item_ix = v.item_ix
												left outer join min.df_godown_item_loca l on f.item_ix = l.item_ix			 
												left outer join min.tr_gnb_ord_detl o on f.item_ix = o.item_ix			 
												left outer join min.tr_gnb_sppu_ind_detl d on f.item_ix = d.item_ix
												left outer join min.tr_gnb_sppu_ind_edetl e on f.item_ix = e.item_ix			 			 
												left outer join min.tr_gnb_sppu_lpur_detl p on f.item_ix = p.item_ix			 			 
												left outer join min.tr_gnb_sppu_purc_detl u on f.item_ix = u.item_ix			 			 
												left outer join min.tr_gnb_w_wsbl_itdetl w on f.item_ix = w.item_ix		
												left outer join min.df_gnb_sp_rt r on f.item_ix = r.item_ix	 	
												left outer join min.tr_gnb_rjob_req j on f.item_ix = j.item_ix	 
												left outer join min.tr_gnb_spbl_detl k on f.item_ix = k.item_ix
												left outer join min.tr_gnb_spchbl_detl c on f.item_ix = c.item_ix	

where  v.item_ix is null
and l.item_ix is null
and o.item_ix is null
and k.item_ix is null
and c.item_ix is null
and r.item_ix is null
and j.item_ix is null
and w.item_ix is null
and u.item_ix is null
and p.item_ix is null
and d.item_ix is null
and e.item_ix is null);

delete from  min.df_acgr ;


delete from min.df_ac
where ac_ix in(
select a.ac_ix  from min.df_ac a left outer join min.df_fa_post p on a.ac_ix = p.ac_ix
											left outer join min.df_gnb_cont c on a.ac_ix = c.ac_ix
											left outer join min.df_gnb_cust u on a.ac_ix = u.ac_ix
											left outer join min.df_gnb_mf mc on a.ac_ix = mc.spbl_ac_ix_c
											left outer join min.df_gnb_mf md on a.ac_ix = md.spbl_ac_ix_d
											left outer join min.df_gnb_mf mg on a.ac_ix = mg.spbl_ac_ix_g
											left outer join min.df_gnb_mf ml on a.ac_ix = ml.sppu_lpur_ac_ix
											left outer join min.df_gnb_mf mv on a.ac_ix = mv.vhbl_ac_ix_purc
											left outer join min.df_gnb_stax s on a.ac_ix = s.ac_ix
											left outer join min.df_gnb_supp l on a.ac_ix = l.ac_ix
											left outer join min.tr_fa_detl d on a.ac_ix = d.ac_ix
											left outer join min.tr_gnb_dcn1 da on a.ac_ix = da.ac_ix
											left outer join min.tr_gnb_dcn1 dp on a.ac_ix = dp.ac_ix_p_s
											left outer join min.tr_gnb_dcn1_cdetl dc on a.ac_ix = dc.ac_ix
											left outer join min.tr_gnb_spbl sp on a.ac_ix = sp.ac_ix_sale
											left outer join min.tr_gnb_sppu_lpur sl on a.ac_ix = sl.ac_ix_purc
											left outer join min.tr_gnb_sppu_purc pu on a.ac_ix = pu.ac_ix_purc
											left outer join min.tr_gnb_sppu_spr sr on a.ac_ix = sr.ac_ix_purc
											left outer join min.tr_gnb_v_vhbl v on a.ac_ix = v.ac_ix_ps
											left outer join min.tr_gnb_w_fsc f on a.ac_ix = f.ac_ix_sale
											left outer join min.tr_gnb_w_sublet t on a.ac_ix = t.ac_ix_purc
where p.ac_ix is null
and c.ac_ix is null
and u.ac_ix is null
and mc.spbl_ac_ix_c is null
and md.spbl_ac_ix_d is null
and mg.spbl_ac_ix_g is null
and ml.sppu_lpur_ac_ix is null
and mv.vhbl_ac_ix_purc is null
and s.ac_ix is null
and l.ac_ix is null
and d.ac_ix is null
and da.ac_ix is null
and dp.ac_ix_p_s is null
and dc.ac_ix is null
and sp.ac_ix_sale is null
and sl.ac_ix_purc is null
and pu.ac_ix_purc is null
and sr.ac_ix_purc is null
and v.ac_ix_ps is null
and f.ac_ix_sale is null
and t.ac_ix_purc is null);

delete from min.df_gnb_cust
where cust_ix in(select c.cust_ix from min.df_gnb_cust c 
						left outer join min.df_gnb_chas h on c.cust_ix = h.cust_ix
						left outer join min.df_gnb_rjob r on c.cust_ix = r.cust_ix
						left outer join min.tr_gnb_ord o on c.cust_ix = o.cust_ix
						left outer join min.tr_gnb_spbl s on c.cust_ix = s.cust_ix
						left outer join min.tr_gnb_spch p on c.cust_ix = p.cust_ix
						left outer join min.tr_gnb_v_vhbl v on c.cust_ix = v.vcust_ix
						left outer join min.tr_gnb_w_wsbl w on c.cust_ix = w.cust_ix
where h.cust_ix is null
and r.cust_ix is null
and o.cust_ix is null
and s.cust_ix is null
and p.cust_ix is null
and w.cust_ix is null
and v.vcust_ix is null);


delete from min.df_gnb_model
where model_ix in(select m.model_ix from min.df_gnb_model m
							left outer join min.df_gnb_chas c on c.model_ix = m.model_ix
							left outer join min.tr_gnb_v_vhbl v on v.model_ix = m.model_ix
where c.model_ix is null
and v.model_ix is null);

