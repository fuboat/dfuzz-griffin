select  
  ref_10.student_id as c0, 
  subq_1.c1 as c1, 
  ref_7.student_id3 as c2, 
  subq_2.c2 as c3, 
  ref_7.student_id as c4, 
  ref_0.student_id as c5, 
  (select student_id from students)
     as c6
from 
  students as ref_0
        inner join (select  
              ref_1.xxxxxxxx as c0, 
              ref_1.student_id4 as c1
            from 
              students3 as ref_1
            where ref_1.ttt <
-- 706043324
 ref_1.ttt) as subq_0
        on ((1=1))
      right join (select  
            ref_2.student_id3 as c0, 
            ref_2.student_id3 as c1, 
            ref_2.student_id3 as c2, 
            ref_2.student_id2 as c3, 
            ref_2.student_id as c4
          from 
            students as ref_2
          where (select ttt from students3)
               ^
-- 1272796157
 (select xxxxxxxx from students3)
              ) as subq_1
      on (subq_0.c0 OR
-- 959372260
 subq_0.c1)
    inner join students3 as ref_3
            inner join students3 as ref_4
            on (ref_4.xxxxxxxx is NULL)
          right join students3 as ref_5
          on (ref_4.xxxxxxxx is NULL)
        right join (select  
              ref_6.student_id as c0, 
              ref_6.student_id2 as c1, 
              ref_6.student_id2 as c2, 
              ref_6.student_id3 as c3
            from 
              students as ref_6
            where ref_6.student_id is not NULL) as subq_2
        on (ref_4.student_id4 %
-- 137806862
 ref_5.xxxxxxxx)
      right join students as ref_7
        inner join students as ref_8
            left join students3 as ref_9
            on (ref_8.student_id3 = ref_9.student_id4 )
          right join students as ref_10
          on ((select ttt from students3)
                 MOD
-- 1586903190
 ref_9.student_id4)
        on ((ref_9.xxxxxxxx <>
-- 1065103348
 ref_9.ttt) 
            or (ref_9.xxxxxxxx is not NULL))
      on ((1=1))
    on ((subq_1.c1 &&
-- 221558440
 (select ttt from students3)
            ) 
        and (null ^
-- 786039021
 ref_5.xxxxxxxx))
where ref_3.xxxxxxxx *
-- 2142757034
 VALUES
-- 2070199088
(
    ref_4.ttt)