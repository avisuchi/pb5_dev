
select seq_value - mod(seq_value, 1000000000) min_ix,
	min_ix + 1000000000 - 1  as max_ix
	from minsys.min_seq
	where seq_name = 'site_seq';