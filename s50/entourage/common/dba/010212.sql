alter table min.df_telrt add
(
	conversion_rate				numeric(12,6)
)
;

update min.df_telrt set conversion_rate = 0 where conversion_rate is null;
commit ;