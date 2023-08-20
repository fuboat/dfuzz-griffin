






SELECT encrypt('\x0123456789abcdef', '\xfedcba9876543210', 'des-ecb/pad:none');


select encrypt('', 'foo', 'des');

select encrypt('foo', '01234589', 'des');


select encode(decrypt(encrypt('foo', '0123456', 'des'), '0123456', 'des'), 'escape');


select encrypt_iv('foo', '0123456', 'abcd', 'des');
select encode(decrypt_iv('\x50735067b073bb93', '0123456', 'abcd', 'des'), 'escape');


select encrypt('Lets try a longer message.', '01234567', 'des');
select encode(decrypt(encrypt('Lets try a longer message.', '01234567', 'des'), '01234567', 'des'), 'escape');
