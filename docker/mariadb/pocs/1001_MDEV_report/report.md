@cvicentiu I simply tested these bugs with the following versions on docker hub: 11.1.2, 11.0.3, 10.11.5, 10.10.6, 10.9.8, 10.8.8, 10.7.8, 10.6.15, and 11.0.2, 10.11.2, 10.10.2, 10.9.2, 10.8.2, 10.7.1, 10.6.0.

The result is that, 
MDEV-32289 can be reproduced on 10.7.1, 10.8.2, 10.9.2, 11.0.2, 11.0.3, 11.1.2 among the tested versions;
MDEV-32292, MDEV-32308, MDEV-32323, MDEV-32327 can be reproduced on 10.7.1+ (and 10.6.15);
MDEV-32297 can be reproduced on 11.0.2+ (and 10.6.15, 10.8.8, 10.9.8, 10.10.6, 10.11.5);
MDEV-32298, MDEV-32321 can be reproduced on 10.10.2+ (and 10.6.15, 10.7.8, 10.8.8, 10.9.8);
MDEV-32302, MDEV-32307 can be reproduced on 10.7.1+;
MDEV-32310 can be reproduced on 10.6.0+ (except 10.10.2);
MDEV-32317 can be reproduced on 10.9.2+ (and 10.6.15, 10.7.8, 10.8.8);
MDEV-32326 can be reproduced on 10.11.2+ (and 10.6.15, 10.7.8, 10.8.8, 10.9.8, 10.10.6);
*The others* (MDEV-32289, MDEV-32290, MDEV-32292 to MDEV-32331 except above ones) can be reproduced on 10.6.0+ among the tested versions.

(I am not sure whether this way to test bugs with older versions is correct; if any step is wrong, please point out, thanks.)
