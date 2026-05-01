//drop table min.tr_purch_detl;
//drop table min.tr_purch;
//drop table min.tr_issue_detl;
//drop table min.tr_issue;
//
CREATE TABLE min.tr_issue
      (min_uid 		varchar(50) NOT NULL,
       timestamp 		timestamp,
       min_mid 		varchar(50) ,
       min_stat 		varchar(50) ,
       issue_ix 		numeric(18,0) NOT NULL,
       docno 			varchar(15) ,
       docdt 			date NOT NULL,
       cost_ix 		numeric(18,0),
       site_ix 		numeric(18,0) NOT NULL,
       co_ix 			numeric(18,0) NOT NULL,
       value 			numeric(12,2) NOT NULL,
       narration 		varchar(2000),
       from_cost_ix 	numeric(18,0),
		primary key (issue_ix),
		foreign key cost_ix(cost_ix) references min.df_cost,
		foreign key co_ix(co_ix) references min.df_co,
		foreign key from_cost_ix(from_cost_ix) references min.df_cost
		);
 
create index tr_issue_I1 on min.tr_issue(docdt);
 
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
		foreign key item_ix(item_ix) references min.df_item
);

CREATE TABLE min.tr_purch
        (min_uid 			varchar(50) NOT NULL,
       timestamp 			timestamp,
       min_mid 			varchar(50) ,
       min_stat 			varchar(50) ,
       purch_ix 			numeric(18,0) NOT NULL,
       docno 				varchar(15) ,
       docdt 				date NOT NULL,
       site_ix 			numeric(18,0) NOT NULL,
       co_ix 				numeric(18,0) NOT NULL,
       pb_ix 				numeric(18,0) NOT NULL,
       ac_ix 				numeric(18,0) NOT NULL,
       fa_ix 				numeric(18,0) NOT NULL,
       fa_inv_ix 			numeric(18,0) NOT NULL,
       value 				numeric(12,2) NOT NULL,
       other_adj 			numeric(12,2) NOT NULL,
       bill_value 		numeric(12,2) NOT NULL,
       narration 			varchar(2000) ,
       adj_id 				numeric(18,0), 
		primary key (purch_ix),
		foreign key pb_ix(pb_ix) references min.df_pb,
		foreign key co_ix(co_ix) references min.df_co,
		foreign key ac_ix(ac_ix) references min.df_ac
);

create index tr_purch_I1 on min.tr_purch(docdt);

CREATE TABLE min.tr_purch_detl
        (purch_ix 		numeric(18,0) NOT NULL,
       purch_detl_ix 	numeric(18,0) NOT NULL,
       item_ix 			numeric(18,0) NOT NULL,
       qnty 				numeric(12,4) NOT NULL,
       rate 				numeric(12,2) NOT NULL,
       value 				numeric(12,2) NOT NULL,
       narration 			varchar(10) ,
       slno 				numeric(5,0) NOT NULL,
       itld_ix 			numeric(18,0) NOT NULL,
		primary key (purch_detl_ix),
		foreign key purch_ix(purch_ix) references min.tr_purch,
		foreign key item_ix(item_ix) references min.df_item
);
 
CREATE TABLE min.tr_sale
       (min_uid 			varchar(50) NOT NULL,
       timestamp 			timestamp,
       min_mid 			varchar(50) ,
       min_stat 			varchar(50) ,
       sale_ix 			numeric(18,0) NOT NULL,
       docno 				varchar(15) ,
       docdt 				date NOT NULL,
       site_ix 			numeric(18,0) NOT NULL,
       co_ix 				numeric(18,0) NOT NULL,
       pb_ix 				numeric(18,0) NOT NULL,
       ac_ix 				numeric(18,0) NOT NULL,
       fa_ix 				numeric(18,0) NOT NULL,
       fa_inv_ix 			numeric(18,0) NOT NULL,
       value 				numeric(12,2) NOT NULL,
       other_adj 			numeric(12,2) NOT NULL,
       bill_value 		numeric(12,2) NOT NULL,
       narration 			varchar(2000) ,
       adj_id 				numeric(18,0), 
		primary key (sale_ix),
		foreign key pb_ix(pb_ix) references min.df_pb,
		foreign key co_ix(co_ix) references min.df_co,
		foreign key ac_ix(ac_ix) references min.df_ac
);

create index tr_sale_I1 on min.tr_sale(docdt);

grant all on min.tr_sale to min_user ;

CREATE TABLE min.tr_sale_detl
        (sale_ix 		numeric(18,0) NOT NULL,
       sale_detl_ix 	numeric(18,0) NOT NULL,
       item_ix 			numeric(18,0) NOT NULL,
       qnty 				numeric(12,4) NOT NULL,
       rate 				numeric(12,2) NOT NULL,
       value 				numeric(12,2) NOT NULL,
       narration 			varchar(10) ,
       slno 				numeric(5,0) NOT NULL,
       itld_ix 			numeric(18,0) NOT NULL,
		primary key (sale_detl_ix),
		foreign key sale_ix(sale_ix) references min.tr_sale,
		foreign key item_ix(item_ix) references min.df_item
);
 
grant all on min.tr_sale_detl to min_user ;

