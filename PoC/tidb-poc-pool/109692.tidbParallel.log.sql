select  
  subq_1.c4 as c0, 
  subq_0.c6 as c1, 
  subq_1.c0 as c2
from 
  students3 as ref_0
        right join (select  
              (select student_id2 from students)
                 as c0, 
              ref_1.student_id3 as c1, 
              (select student_id2 from students)
                 as c2, 
              ref_1.student_id as c3, 
              ref_1.student_id as c4, 
              ref_1.student_id2 as c5, 
              ref_1.student_id2 as c6, 
              ref_1.student_id2 as c7, 
              ref_1.student_id as c8, 
              ref_1.student_id3 as c9, 
              ref_1.student_id as c10, 
              ref_1.student_id as c11, 
              ref_1.student_id3 as c12, 
              ref_1.student_id3 as c13, 
              ref_1.student_id2 as c14, 
              ref_1.student_id as c15, 
              ref_1.student_id as c16, 
              ref_1.student_id as c17
            from 
              students as ref_1
            where EXISTS (
              select  
                  ref_2.student_id4 as c0
                from 
                  students3 as ref_2
                where ref_1.student_id2 >=
-- 109739468
 null)) as subq_0
        on (subq_0.c1 is NULL)
      right join students3 as ref_3
      on ((1=1))
    left join (select  
          ref_4.ttt as c0, 
          ref_4.student_id4 as c1, 
          ref_4.student_id4 as c2, 
          ref_4.xxxxxxxx as c3, 
          ref_4.student_id4 as c4
        from 
          students3 as ref_4
        where ref_4.xxxxxxxx >=
-- 233959875
 ref_4.xxxxxxxx) as subq_1
    on ((subq_1.c4 MOD
-- 1626660123
 subq_0.c10) 
        and ((1=1)))
where ref_3.ttt LIKE
-- 419550671
 VALUES
-- 1490778263
(
    ref_3.xxxxxxxx)