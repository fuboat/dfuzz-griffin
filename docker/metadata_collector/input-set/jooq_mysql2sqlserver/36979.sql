select (len(trim(coalesce(@@ssl_crl, ''))) + len(trim(coalesce(@@ssl_crlpath, ''))));
