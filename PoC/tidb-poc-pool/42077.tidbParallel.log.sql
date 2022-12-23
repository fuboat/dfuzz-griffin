select  
  subq_2.c1 as c0, 
  subq_1.c0 as c1
from 
  (select  
          subq_0.c1 as c0
        from 
          (select  
                ref_0.student_id4 as c0, 
                ref_0.ttt as c1, 
                ref_0.ttt as c2, 
                ref_0.xxxxxxxx as c3, 
                49 as c4, 
                ref_0.xxxxxxxx as c5, 
                ref_0.ttt as c6, 
                ref_0.ttt as c7, 
                ref_0.ttt as c8, 
                ref_0.student_id4 as c9
              from 
                students3 as ref_0
              where ref_0.xxxxxxxx >=
-- 1983690368
 ref_0.xxxxxxxx) as subq_0
        where subq_0.c3 *
-- 155324914
 subq_0.c5) as subq_1
    right join students as ref_1
      right join (select  
            ref_2.ttt as c0, 
            ref_2.xxxxxxxx as c1, 
            ref_2.student_id4 as c2, 
            ref_2.xxxxxxxx as c3
          from 
            students3 as ref_2
          where (ref_2.ttt ^
-- 1675518157
 ref_2.ttt) 
            and (EXISTS (
              select  
                  ref_2.xxxxxxxx as c0, 
                  ref_3.student_id4 as c1, 
                  ref_3.xxxxxxxx as c2, 
                  (select student_id2 from students)
                     as c3, 
                  ref_2.student_id4 as c4, 
                  ref_3.student_id4 as c5
                from 
                  students3 as ref_3
                where ref_3.xxxxxxxx *
-- 338888228
 ref_2.ttt))) as subq_2
      on (93 %
-- 756898537
 subq_2.c0)
    on (subq_1.c0 = subq_2.c0 )
where VALUES
-- 1612071710
(
    subq_1.c0) LIKE
-- 777720504
 ref_1.student_id2