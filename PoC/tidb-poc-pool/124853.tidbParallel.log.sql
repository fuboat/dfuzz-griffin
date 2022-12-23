select  
  case when ref_2.xxxxxxxx is NULL then 68 else 68 end
     as c0, 
  MAKE_SET
-- 1678904805
(
    subq_0.c0,
    98) as c1
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.ttt as c2, 
          (select xxxxxxxx from students3)
             as c3, 
          ref_0.xxxxxxxx as c4
        from 
          students3 as ref_0
        where (ref_0.ttt is NULL) 
          or ((ref_0.xxxxxxxx &&
-- 354474841
 ref_0.student_id4) 
            and (EXISTS (
              select  
                  ref_1.student_id4 as c0, 
                  ref_0.ttt as c1, 
                  ref_1.xxxxxxxx as c2, 
                  ref_0.ttt as c3, 
                  ref_1.student_id4 as c4, 
                  ref_0.ttt as c5, 
                  ref_1.xxxxxxxx as c6, 
                  ref_0.ttt as c7, 
                  ref_0.ttt as c8, 
                  ref_0.xxxxxxxx as c9, 
                  ref_0.xxxxxxxx as c10, 
                  ref_1.ttt as c11, 
                  ref_1.xxxxxxxx as c12, 
                  41 as c13, 
                  58 as c14, 
                  (select student_id2 from students)
                     as c15, 
                  ref_1.student_id4 as c16, 
                  67 as c17, 
                  ref_1.ttt as c18, 
                  43 as c19, 
                  ref_0.ttt as c20
                from 
                  students3 as ref_1
                where ref_1.xxxxxxxx is not NULL)))) as subq_0
    right join students3 as ref_2
    on ((ref_2.ttt <
-- 2001252297
 subq_0.c4) 
        and (subq_0.c3 ^
-- 1348408099
 subq_0.c2))
where subq_0.c1 <>
-- 2022102749
 VALUES
-- 205433364
(
    subq_0.c0)