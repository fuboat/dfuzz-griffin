select thread_id from performance_schema.threads where PROCESSLIST_ID = @conid;
