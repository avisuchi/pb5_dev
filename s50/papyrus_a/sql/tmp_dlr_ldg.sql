deop table min.tmp_deal_ldg ;

CREATE TABLE min.tmp_deal_ldg
        (cust_ix numeric(18,0) ,
       	doc_dt date ,
       	qnty numeric(10,2) ,
       	amount numeric(12,2) ,
       	particulars varchar(100) ,
       	trn_id varchar(3) );

grant all on min.tmp_deal_ldg to min_user;
 
