//select count(*),co_ix,chal_no,doc_type,acyear_ix from min.tr_chal
//group by co_ix,chal_no,doc_type,acyear_ix having
//count(*) > 1;

//CREATE UNIQUE INDEX chal_no_i
//        ON min.tr_chal
//        (co_ix,
//			chal_no ,
//       	doc_type ,
//       	acyear_ix );

alter table min.tr_chal add(billed_yn varchar(10));


