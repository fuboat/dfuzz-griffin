select  
  subq_1.c5 as c0
from 
  (select  
        ref_2.student_id4 as c0, 
        ref_2.student_id4 as c1, 
        subq_0.c2 as c2, 
        ref_2.student_id4 as c3, 
        ref_2.student_id4 as c4, 
        ref_2.ttt as c5, 
        subq_0.c0 as c6, 
        subq_0.c3 as c7
      from 
        (select  
                ref_0.xxxxxxxx as c0, 
                ref_0.xxxxxxxx as c1, 
                ref_0.ttt as c2, 
                ref_0.student_id4 as c3
              from 
                students3 as ref_0
              where (ref_0.ttt XOR
-- 1737297171
 ref_0.ttt) 
                or (EXISTS (
                  select  
                      ref_1.student_id as c0, 
                      ref_0.xxxxxxxx as c1, 
                      ref_1.student_id as c2, 
                      (select student_id from students)
                         as c3
                    from 
                      students as ref_1
                    where ref_0.xxxxxxxx is not NULL))) as subq_0
          left join students3 as ref_2
          on ((1=1))
      where (1=1)) as subq_1
where (subq_1.c0 |
-- 1570051199
 VALUES
-- 1218374183
(
      subq_1.c5)) 
  and (subq_1.c6 |
-- 546997027
 subq_1.c2)