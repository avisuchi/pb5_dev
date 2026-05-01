alter table min.tr_gnb_ord_detl add(l_rate numeric(10,2),
											 disc_rate numeric(6,2),
												net_rate numeric(10,2));

alter table min.tr_gnb_ord_detl add(hnd_rate numeric(6,2));