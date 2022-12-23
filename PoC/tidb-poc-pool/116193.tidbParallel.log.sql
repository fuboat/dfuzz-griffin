select  
  subq_1.c2 as c0, 
  subq_1.c3 as c1, 
  subq_1.c4 as c2, 
  subq_1.c1 as c3
from 
  (select  
        subq_0.c4 as c0, 
        ref_4.xxxxxxxx as c1, 
        subq_0.c1 as c2, 
        ref_2.student_id3 as c3, 
        ref_2.student_id3 as c4, 
        ref_2.student_id2 as c5, 
        35 as c6
      from 
        (select  
                ref_1.ttt as c0, 
                ref_0.student_id4 as c1, 
                ref_1.xxxxxxxx as c2, 
                ref_0.ttt as c3, 
                ref_0.ttt as c4, 
                ref_1.xxxxxxxx as c5, 
                ref_0.student_id4 as c6
              from 
                students3 as ref_0
                  inner join students3 as ref_1
                  on ((1=1))
              where 26 is NULL) as subq_0
          right join students as ref_2
            right join students3 as ref_3
              inner join students3 as ref_4
              on ((1=1))
            on (ref_3.xxxxxxxx &
-- 1920083750
 ref_3.ttt)
          on (subq_0.c0 = ref_4.ttt )
      where ref_4.student_id4 is not NULL) as subq_1
where (subq_1.c1 &&
-- 717868312
 subq_1.c1) 
  and ((subq_1.c1 =
-- 1900337754
 subq_1.c0) 
    or (VALUES
-- 2043416395
(
        subq_1.c0) is NULL))