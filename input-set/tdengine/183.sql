(select server_status()) union all (select server_status());
(select client_version()) union all (select server_version());
