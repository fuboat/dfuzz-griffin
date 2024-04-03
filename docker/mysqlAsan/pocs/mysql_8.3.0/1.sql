SELECT AES_DECRYPT ( 'my_text' , 'my_key_string' , '' , QUOTE ( 0 ) ) ;

/*
#0 0x2e54c95 in strlen (/root/bin_original_asan/usr/local/mysql/bin/mysqld+0x2e54c95)
#1 0x2f72d0f in std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::assign(char const*) /usr/bin/../lib/gcc/x86_64-linux-gnu/10/../../../../include/c++/10/bits/basic_string.h:1452:6

gsignal+0xcb
*/