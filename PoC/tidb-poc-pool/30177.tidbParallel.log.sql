select  
  subq_0.c1 as c0, 
  ref_0.xxxxxxxx as c1, 
  subq_0.c6 as c2
from 
  students3 as ref_0
    right join (select  
          ref_1.xxxxxxxx as c0, 
          ref_1.student_id4 as c1, 
          ref_1.student_id4 as c2, 
          ref_1.xxxxxxxx as c3, 
          ref_1.student_id4 as c4, 
          ref_1.student_id4 as c5, 
          ref_1.student_id4 as c6, 
          ref_1.student_id4 as c7, 
          ref_1.ttt as c8
        from 
          students3 as ref_1
        where (1<>1)) as subq_0
    on (EXISTS (
        select  
            ref_0.ttt as c0, 
            subq_0.c8 as c1, 
            subq_0.c5 as c2, 
            ref_2.xxxxxxxx as c3, 
            ref_2.student_id4 as c4, 
            (select xxxxxxxx from students3)
               as c5, 
            ref_0.xxxxxxxx as c6, 
            ref_0.ttt as c7, 
            ref_2.student_id4 as c8, 
            subq_0.c2 as c9, 
            ref_0.xxxxxxxx as c10, 
            ref_0.ttt as c11
          from 
            students3 as ref_2
          where subq_0.c4 is not NULL))
where case when subq_0.c4 MOD
-- 591209039
 ref_0.xxxxxxxx then VALUES
-- 1403667873
(
      subq_0.c6) else VALUES
-- 1403667873
(
      subq_0.c6) end
     <=
-- 195197077
 subq_0.c5