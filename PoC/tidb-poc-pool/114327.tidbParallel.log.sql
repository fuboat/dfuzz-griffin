select  
  ref_3.student_id2 as c0, 
  subq_0.c18 as c1
from 
  (select  
          ref_2.ttt as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_1.ttt as c2, 
          ref_1.xxxxxxxx as c3, 
          ref_1.ttt as c4, 
          VALUES
-- 1612071710
(
            ref_1.student_id4) as c5, 
          ref_2.ttt as c6, 
          ref_0.ttt as c7, 
          ref_0.student_id4 as c8, 
          INTERVAL
-- 1229999242
(
            ref_0.xxxxxxxx,
            ref_0.xxxxxxxx) as c9, 
          (select student_id from students)
             as c10, 
          ref_1.xxxxxxxx as c11, 
          (select xxxxxxxx from students3)
             as c12, 
          ref_1.xxxxxxxx as c13, 
          ref_1.ttt as c14, 
          ref_0.ttt as c15, 
          ref_0.student_id4 as c16, 
          ref_0.ttt as c17, 
          ref_0.xxxxxxxx as c18, 
          ref_0.student_id4 as c19
        from 
          students3 as ref_0
            inner join students3 as ref_1
              left join students3 as ref_2
              on ((1=1))
            on (ref_0.student_id4 is NULL)
        where ref_0.student_id4 XOR
-- 1930772757
 ref_0.student_id4) as subq_0
    inner join students as ref_3
    on ((case when ((1=1)) 
              and (subq_0.c7 AND
-- 1315209188
 subq_0.c12) then subq_0.c5 else subq_0.c5 end
             =
-- 1065311705
 subq_0.c17) 
        or (ref_3.student_id is NULL))
where (subq_0.c3 =
-- 1253207672
 subq_0.c8) 
  or (subq_0.c7 XOR
-- 1353436873
 (select xxxxxxxx from students3)
      )