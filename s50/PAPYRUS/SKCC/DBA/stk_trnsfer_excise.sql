drop TABLE min.tr_issue ;
CREATE TABLE min.tr_issue
      (min_uid 		varchar(50) NOT NULL,
       timestamp 		timestamp,
       min_mid 		varchar(50) ,
       min_stat 		varchar(50) ,
       issue_ix 		numeric(18,0) NOT NULL,
		 rcpt_issue		char(1) not null,
       docno 			varchar(15) ,
       docdt 			date NOT NULL,
       godown_ix 		numeric(18,0),
       site_ix 		numeric(18,0) NOT NULL,
       co_ix 			numeric(18,0) NOT NULL,
       value 			numeric(12,2) NOT NULL,
       narration 		varchar(2000),
       from_godown_ix numeric(18,0),
		primary key (issue_ix),
		foreign key co_ix(co_ix) references min.df_co,
		foreign key godown_ix(godown_ix) references min.df_godown,
		foreign key from_godown_ix(godown_ix) references min.df_godown
		);
 
create index tr_issue_I1 on min.tr_issue(docdt);
grant all on	min.tr_issue	to	 min_user	;
 

drop TABLE min.tr_issue_detl ;
CREATE TABLE min.tr_issue_detl
        (issue_ix 		numeric(18,0) NOT NULL,
       issue_detl_ix 	numeric(18,0) NOT NULL,
       item_ix 			numeric(18,0) NOT NULL,
       qnty 				numeric(12,4) NOT NULL,
       rate 				numeric(12,2) NOT NULL,
       value 				numeric(12,2) NOT NULL,
       narration 			varchar(10) ,
       slno 				numeric(5,0) NOT NULL,
       itld_ix 			numeric(18,0),
       from_itld_ix 		numeric(18,0),
		primary key (issue_detl_ix),
		foreign key issue_ix(issue_ix) references min.tr_issue,
		foreign key item_ix(item_ix) references min.df_qlty
);

grant all on	min.tr_issue_detl	to	 min_user	;

alter table min.tr_issue add(from_itld_ix numeric (18,0));

alter table min.tr_purch add(excise_rt numeric (10,3),
									  excise_amt numeric (18,2),
									  cess1_rt numeric (10,3),
									  cess1_amt numeric (18,2),
									  cess2_rt numeric (10,3),
									  cess2_amt numeric (18,2),
									  cess3_rt numeric (10,3),
									  cess3_amt numeric (18,2));

alter table min.tr_chal_inv_detl add (purch_detl_ix numeric(18,0),
foreign key (purch_detl_ix) references min.tr_purch_detl(purch_detl_ix));

alter table   min.tr_issue_detl add(no_of_bales numeric(10,2)  ,
					                    no_of_reams numeric(10,2)  );

