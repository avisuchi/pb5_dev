
drop  INDEX "tc_from_no_purc"
;
CREATE  INDEX "tc_from_no_purc"
        ON "min"."tr_purch_detl"
        ("tc_preffix",
				"tc_fr_no" );
 
//CREATE  INDEX "tr_to_no_purc"
//        ON "min"."tr_purch_detl"
//        ("tc_preffix" ,
//       "tc_to_no" );
// 
//CREATE  INDEX "tc_from_no_sale"
//        ON "min"."tr_sale_detl"
//        ("tc_preffix" ,
//       "tc_fr_no" );
// 
//CREATE  INDEX "tc_to_no_sale"
//        ON "min"."tr_sale_detl"
//        ("tc_preffix" ,
//       "tc_to_no" );
//