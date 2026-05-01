alter table min.tr_gnb_sppu_ind_edetl add(
  qnty07		number(18,4),
  qnty08		number(18,4),
  qnty09		number(18,4),
  qnty10		number(18,4),
  qnty11		number(18,4),
  qnty12		number(18,4),
  valid_upto_dt07 date,
  valid_upto_dt08 date,
  valid_upto_dt09 date,
  valid_upto_dt10 date,
  valid_upto_dt11 date,
  valid_upto_dt12 date,
  valid_upto_dt13 date);

alter table min.tr_gnb_w_wsbl_lbdetl add (notes varchar2(50));

alter table min.tr_gnb_w_wsbl_itdetl add (notes varchar2(50));