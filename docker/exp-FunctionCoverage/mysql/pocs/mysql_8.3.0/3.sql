SELECT '$[0 0]' AS x, (SELECT x GROUP BY ROLLUP (x)) FROM information_schema.statistics ORDER BY index_comment;

/*

*/