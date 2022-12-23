select  
  ref_5.student_id4 as c0, 
  ref_5.ttt as c1, 
  case when (select student_id from students)
         <=
-- 1143408282
 subq_0.c1 then subq_1.c0 else subq_1.c0 end
     as c2, 
  case when (select student_id from students)
         ^
-- 19485054
 nullif(subq_1.c2,
        subq_1.c0) then ref_5.xxxxxxxx else ref_5.xxxxxxxx end
     as c3, 
  WEEK
-- 1588673369
(
    subq_0.c2,
    ref_1.xxxxxxxx) as c4, 
  case when (((select ttt from students3)
             |
-- 358984857
 (select xxxxxxxx from students3)
            ) 
        and ((ref_3.student_id3 &&
-- 221558440
 ref_5.ttt) 
          or (ref_4.xxxxxxxx !=
-- 1315634022
 ref_2.xxxxxxxx))) 
      or ((subq_0.c7 <=
-- 1473442062
 35) 
        or ((ref_6.student_id &
-- 1411549676
 ref_0.xxxxxxxx) 
          or (subq_1.c1 >=
-- 1023457753
 (select ttt from students3)
              ))) then ref_2.ttt else ref_2.ttt end
     as c5, 
  coalesce(56,
    43) as c6, 
  ref_6.student_id2 as c7, 
  ref_6.student_id as c8, 
  subq_1.c1 as c9, 
  subq_1.c0 as c10, 
  13 as c11
from 
  students3 as ref_0
      inner join students3 as ref_1
        right join students3 as ref_2
              left join students as ref_3
                right join students3 as ref_4
                on (ref_4.student_id4 *
-- 150122846
 ref_4.ttt)
              on (null <>
-- 1065103348
 ref_4.ttt)
            inner join students3 as ref_5
            on (ref_2.student_id4 /
-- 1605908235
 ref_2.ttt)
          right join students as ref_6
          on (ref_2.ttt &&
-- 1330573317
 ref_5.ttt)
        on (ref_2.xxxxxxxx ||
-- 217871137
 ref_1.ttt)
      on ((select ttt from students3)
             >=
-- 1277849958
 (select xxxxxxxx from students3)
            )
    right join (select  
            ref_7.student_id2 as c0, 
            ref_8.ttt as c1, 
            ref_7.student_id2 as c2, 
            ref_7.student_id as c3, 
            ref_7.student_id as c4, 
            ref_7.student_id2 as c5, 
            ref_8.student_id4 as c6, 
            ref_7.student_id2 as c7, 
            ref_7.student_id3 as c8, 
            35 as c9, 
            ref_7.student_id3 as c10
          from 
            students as ref_7
              inner join students3 as ref_8
              on ((1<>1))
          where ref_8.ttt <
-- 706043324
 ref_8.ttt) as subq_0
      inner join (select  
            ref_9.student_id as c0, 
            ref_9.student_id3 as c1, 
            ref_9.student_id as c2
          from 
            students as ref_9
          where (ref_9.student_id2 ||
-- 1941727088
 ref_9.student_id) 
            and ((null >
-- 2114937732
 null) 
              and (ref_9.student_id2 is NULL))) as subq_1
      on (LOCATE
-- 596769257
(
            subq_0.c1,
            null) >=
-- 767066249
 subq_0.c3)
    on (ref_0.student_id4 %
-- 149798315
 ref_4.ttt)
where (VALUES
-- 6555366
(
      ref_1.ttt) LIKE
-- 1900553541
 subq_1.c1) 
  or (ref_5.ttt /
-- 653468858
 ref_2.xxxxxxxx)