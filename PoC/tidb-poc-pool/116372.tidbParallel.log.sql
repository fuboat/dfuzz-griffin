select  
  subq_1.c1 as c0, 
  case when coalesce(subq_1.c10,
        subq_1.c10) is not NULL then subq_1.c9 else subq_1.c9 end
     as c1
from 
  (select  
        subq_0.c5 as c0, 
        35 as c1, 
        subq_0.c1 as c2, 
        nullif(subq_0.c2,
          subq_0.c2) as c3, 
        subq_0.c3 as c4, 
        subq_0.c3 as c5, 
        subq_0.c5 as c6, 
        subq_0.c4 as c7, 
        6 as c8, 
        subq_0.c1 as c9, 
        subq_0.c4 as c10, 
        subq_0.c3 as c11, 
        subq_0.c1 as c12, 
        subq_0.c3 as c13
      from 
        (select  
              83 as c0, 
              ref_1.student_id4 as c1, 
              ref_2.student_id as c2, 
              ref_1.student_id4 as c3, 
              ref_0.ttt as c4, 
              ref_0.xxxxxxxx as c5
            from 
              students3 as ref_0
                  right join students3 as ref_1
                  on (ref_0.student_id4 = ref_1.student_id4 )
                right join students as ref_2
                on (ref_2.student_id is not NULL)
            where ref_1.ttt OR
-- 1741462701
 ref_2.student_id) as subq_0
      where subq_0.c3 XOR
-- 617983534
 subq_0.c0) as subq_1
where subq_1.c7 >=
-- 953483303
 VALUES
-- 26373053
(
    subq_1.c10)