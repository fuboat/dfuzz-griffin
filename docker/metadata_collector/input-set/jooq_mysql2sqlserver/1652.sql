begin transaction;
commit;
select iif((@num_pages_2 - @num_pages_1) < 5000, 'OK', (@num_pages_2 - @num_pages_1)) num_pages_diff;
commit;
