select  
  case when (1=1) then subq_0.c24 else subq_0.c24 end
     as c0, 
  subq_0.c23 as c1, 
  subq_0.c12 as c2, 
  subq_0.c8 as c3, 
  nullif(subq_0.c3,
    case when (subq_0.c14 is not NULL) 
        or ((select ttt from students3)
             MOD
-- 1031625998
 subq_0.c9) then subq_0.c7 else subq_0.c7 end
      ) as c4, 
  subq_0.c14 as c5, 
  nullif(subq_0.c22,
    subq_0.c16) as c6, 
  subq_0.c2 as c7, 
  BIT_LENGTH
-- 1274835666
(
    subq_0.c10) as c8, 
  BENCHMARK
-- 508622342
(
    subq_0.c22,
    subq_0.c23) as c9, 
  subq_0.c14 as c10, 
  subq_0.c13 as c11, 
  subq_0.c23 as c12, 
  coalesce(AES_DECRYPT
-- 651952074
(
      subq_0.c8,
      subq_0.c10),
    subq_0.c0) as c13, 
  subq_0.c2 as c14, 
  subq_0.c4 as c15
from 
  (select  
        ref_2.ttt as c0, 
        ref_1.student_id as c1, 
        case when (ref_1.student_id |
-- 1005555898
 ref_2.ttt) 
            and ((ref_2.ttt /
-- 1709936136
 ref_2.xxxxxxxx) 
              and (ref_2.xxxxxxxx is NULL)) then ref_0.student_id else ref_0.student_id end
           as c2, 
        64 as c3, 
        (select student_id2 from students)
           as c4, 
        ref_2.student_id4 as c5, 
        ref_2.student_id4 as c6, 
        ref_1.student_id3 as c7, 
        case when (EXISTS (
              select  
                  ref_3.student_id3 as c0, 
                  ref_0.student_id2 as c1
                from 
                  students as ref_3
                where ref_3.student_id2 is NULL)) 
            or (EXISTS (
              select  
                  10 as c0, 
                  ref_2.xxxxxxxx as c1, 
                  ref_4.xxxxxxxx as c2, 
                  ref_0.student_id3 as c3, 
                  ref_1.student_id3 as c4, 
                  ref_1.student_id as c5, 
                  ref_1.student_id as c6, 
                  ref_4.ttt as c7, 
                  ref_4.xxxxxxxx as c8, 
                  ref_0.student_id as c9, 
                  ref_1.student_id2 as c10, 
                  ref_1.student_id2 as c11, 
                  ref_4.student_id4 as c12
                from 
                  students3 as ref_4
                where (1<>1))) then ref_2.student_id4 else ref_2.student_id4 end
           as c8, 
        ref_2.ttt as c9, 
        ref_2.xxxxxxxx as c10, 
        ref_1.student_id2 as c11, 
        ROUND
-- 1284344023
(
          ref_2.xxxxxxxx,
          ref_2.ttt) as c12, 
        ref_2.xxxxxxxx as c13, 
        ref_0.student_id2 as c14, 
        ref_1.student_id3 as c15, 
        ref_2.student_id4 as c16, 
        ref_1.student_id as c17, 
        ref_1.student_id3 as c18, 
        ref_1.student_id as c19, 
        ref_2.student_id4 as c20, 
        ref_1.student_id2 as c21, 
        ref_0.student_id3 as c22, 
        ref_2.ttt as c23, 
        ref_1.student_id as c24
      from 
        students as ref_0
            inner join students as ref_1
            on ((select student_id4 from students3)
                   OR
-- 2082360401
 (select student_id from students)
                  )
          left join students3 as ref_2
          on ((ref_2.ttt !=
-- 647722663
 ref_2.xxxxxxxx) 
              and (((1<>1)) 
                and (((1=1)) 
                  and (ref_2.ttt ^
-- 78432299
 ref_2.ttt))))
      where ref_1.student_id2 *
-- 2091115381
 22) as subq_0
where (((subq_0.c15 is not NULL) 
      or (subq_0.c12 >
-- 560130791
 subq_0.c10)) 
    or (subq_0.c23 !=
-- 647722663
 subq_0.c10)) 
  or ((select student_id from students)
       >=
-- 1083651148
 VALUES
-- 1677930180
(
      subq_0.c23))