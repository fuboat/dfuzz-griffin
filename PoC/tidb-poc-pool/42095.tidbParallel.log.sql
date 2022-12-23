select  
  ref_3.student_id4 as c0, 
  ref_0.student_id2 as c1, 
  ref_1.student_id as c2
from 
  students as ref_0
    left join students as ref_1
        inner join (select  
              ref_2.student_id2 as c0, 
              ref_2.student_id2 as c1, 
              ref_2.student_id3 as c2, 
              ref_2.student_id as c3
            from 
              students as ref_2
            where ref_2.student_id3 >
-- 1422703148
 ref_2.student_id2) as subq_0
        on (ref_1.student_id3 = subq_0.c0 )
      left join students3 as ref_3
      on (ref_1.student_id2 MOD
-- 436756
 ref_3.student_id4)
    on (ref_3.ttt /
-- 713717699
 subq_0.c3)
where (VALUES
-- 1214098358
(
      ref_3.ttt) <>
-- 1724585303
 ref_3.xxxxxxxx) 
  and (case when 22 MOD
-- 1402779368
 ref_3.ttt then ref_3.ttt else ref_3.ttt end
       !=
-- 773607741
 (select student_id4 from students3)
      )