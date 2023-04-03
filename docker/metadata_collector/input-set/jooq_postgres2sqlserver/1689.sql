create type japanese_postal_code from text check (((value like_regex '^\d{3}$') or (value like_regex '^\d{3}-\d{4}$')));
