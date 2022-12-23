select  
  (select student_id2 from students)
     as c0
from 
  (select  
          (select student_id2 from students)
             as c0, 
          ref_0.ttt as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.xxxxxxxx as c3
        from 
          students3 as ref_0
        where ref_0.student_id4 is NULL) as subq_0
    left join students3 as ref_1
      inner join (select  
              49 as c0, 
              (select student_id2 from students)
                 as c1, 
              ref_2.ttt as c2
            from 
              students3 as ref_2
            where (ref_2.ttt *
-- 2110403184
 ref_2.xxxxxxxx) 
              and ((ref_2.xxxxxxxx LIKE
-- 1939535079
 ref_2.xxxxxxxx) 
                and (ref_2.student_id4 MOD
-- 1010787917
 ref_2.student_id4))) as subq_1
        right join students as ref_3
        on ((((1<>1)) 
              and (EXISTS (
                select  
                    ref_3.student_id2 as c0
                  from 
                    students3 as ref_4
                  where ref_4.xxxxxxxx OR
-- 1471830646
 ref_4.ttt))) 
            or (ref_3.student_id3 is not NULL))
      on (coalesce(ref_1.xxxxxxxx,
            ref_1.xxxxxxxx) /
-- 1582445109
 97)
    on (VALUES
-- 1979459132
(
          subq_1.c2) OR
-- 1471830646
 subq_1.c2)
where ((select student_id from students)
       |
-- 1972477476
 subq_0.c0) 
  and (subq_1.c2 *
-- 2110403184
 subq_0.c2)