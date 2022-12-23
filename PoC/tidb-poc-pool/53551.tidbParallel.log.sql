select  
  (select student_id3 from students)
     as c0, 
  subq_1.c0 as c1, 
  subq_1.c2 as c2
from 
  (select  
            ref_0.student_id3 as c0
          from 
            students as ref_0
          where EXISTS (
            select  
                (select student_id from students)
                   as c0, 
                ref_2.xxxxxxxx as c1, 
                ref_1.xxxxxxxx as c2
              from 
                students3 as ref_1
                  inner join students3 as ref_2
                  on (ref_1.ttt <>
-- 1967681095
 ref_1.xxxxxxxx)
              where ref_1.ttt <=
-- 1369321801
 ref_1.ttt)) as subq_0
      inner join students3 as ref_3
      on ((1<>1))
    left join (select  
          ref_4.ttt as c0, 
          ref_4.xxxxxxxx as c1, 
          ref_4.xxxxxxxx as c2, 
          ref_4.xxxxxxxx as c3, 
          (select student_id3 from students)
             as c4, 
          ref_4.xxxxxxxx as c5, 
          ref_4.ttt as c6
        from 
          students3 as ref_4
        where (ref_4.student_id4 is not NULL) 
          or ((ref_4.ttt is not NULL) 
            or ((EXISTS (
                select  
                    ref_4.ttt as c0, 
                    ref_4.xxxxxxxx as c1
                  from 
                    students3 as ref_5
                  where ref_5.student_id4 XOR
-- 1152645729
 ref_5.ttt)) 
              and (ref_4.student_id4 *
-- 1760243555
 ref_4.student_id4)))) as subq_1
    on (subq_0.c0 &
-- 1918502651
 ref_3.student_id4)
where VALUES
-- 1261227241
(
    subq_0.c0) <
-- 502278611
 subq_1.c6