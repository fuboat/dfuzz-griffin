select  
  ref_0.student_id3 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  ref_0.student_id as c3, 
  subq_0.c0 as c4, 
  8 as c5, 
  ref_0.student_id3 as c6, 
  case when ref_0.student_id ^
-- 1145851531
 subq_0.c0 then FORMAT
-- 1329317297
(
      ref_2.student_id3,
      ref_2.student_id3) else FORMAT
-- 1329317297
(
      ref_2.student_id3,
      ref_2.student_id3) end
     as c7
from 
  students as ref_0
      right join (select  
            ref_1.ttt as c0
          from 
            students3 as ref_1
          where ((ref_1.xxxxxxxx is not NULL) 
              or ((((ref_1.xxxxxxxx &&
-- 970328659
 ref_1.ttt) 
                    or (ref_1.ttt |
-- 1072137460
 ref_1.ttt)) 
                  or (ref_1.xxxxxxxx %
-- 1533532977
 null)) 
                and (ref_1.student_id4 XOR
-- 678055628
 ref_1.xxxxxxxx))) 
            and ((1=1))) as subq_0
      on (((select xxxxxxxx from students3)
               >=
-- 1258128816
 ref_0.student_id2) 
          or ((ref_0.student_id3 is NULL) 
            or ((1=1))))
    inner join students as ref_2
    on (ref_2.student_id3 AND
-- 686205931
 subq_0.c0)
where ref_2.student_id =
-- 1665027998
 nullif(COMPRESS
-- 1045183213
(
      coalesce(nullif((select xxxxxxxx from students3)
            ,
          RTRIM
-- 637546316
(
            null)),
        (select xxxxxxxx from students3)
          )),
    nullif(coalesce(case when ref_0.student_id2 &&
-- 55206122
 (select xxxxxxxx from students3)
               then AES_ENCRYPT
-- 1422706954
(
            ref_0.student_id2,
            (select xxxxxxxx from students3)
              ) else AES_ENCRYPT
-- 1422706954
(
            ref_0.student_id2,
            (select xxxxxxxx from students3)
              ) end
          ,
        case when ref_0.student_id2 &
-- 1789413158
 ref_0.student_id3 then null else null end
          ),
      VALUES
-- 174906776
(
        ref_2.student_id2)))