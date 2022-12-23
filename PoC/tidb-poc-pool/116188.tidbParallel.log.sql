select  
  subq_1.c2 as c0, 
  subq_1.c0 as c1, 
  subq_1.c0 as c2, 
  subq_1.c2 as c3, 
  subq_1.c5 as c4, 
  subq_1.c3 as c5, 
  subq_1.c0 as c6, 
  subq_1.c0 as c7, 
  coalesce(subq_1.c0,
    JSON_MERGE_PATCH
-- 1776408229
(
      subq_1.c3,
      subq_1.c3)) as c8, 
  subq_1.c5 as c9
from 
  (select  
        subq_0.c1 as c0, 
        ref_3.student_id4 as c1, 
        subq_0.c6 as c2, 
        ref_3.xxxxxxxx as c3, 
        subq_0.c12 as c4, 
        ref_3.ttt as c5
      from 
        (select  
                ref_0.ttt as c0, 
                ref_0.ttt as c1, 
                ref_0.ttt as c2, 
                ref_1.ttt as c3, 
                ref_1.xxxxxxxx as c4, 
                (select ttt from students3)
                   as c5, 
                30 as c6, 
                ref_0.ttt as c7, 
                (select student_id from students)
                   as c8, 
                ref_0.ttt as c9, 
                ref_1.ttt as c10, 
                ref_1.xxxxxxxx as c11, 
                ref_1.ttt as c12, 
                ref_1.ttt as c13, 
                ref_1.student_id4 as c14
              from 
                students3 as ref_0
                  right join students3 as ref_1
                  on ((1=1))
              where (((1<>1)) 
                  and (ref_1.ttt is NULL)) 
                or (EXISTS (
                  select  
                      ref_0.xxxxxxxx as c0, 
                      ref_2.student_id4 as c1, 
                      ref_2.xxxxxxxx as c2, 
                      (select student_id3 from students)
                         as c3, 
                      ref_0.xxxxxxxx as c4
                    from 
                      students3 as ref_2
                    where (1<>1)))) as subq_0
          right join students3 as ref_3
          on (subq_0.c2 !=
-- 286285603
 ref_3.student_id4)
      where ref_3.ttt is not NULL) as subq_1
where VALUES
-- 1753280680
(
    subq_1.c2) <=
-- 2082603848
 subq_1.c2