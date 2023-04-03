select case when [DHE-RSA-AES256-SHA256] = [TLS_AES_256_GCM_SHA384] then 1 when not ([DHE-RSA-AES256-SHA256] = [TLS_AES_256_GCM_SHA384]) then 0 end;
