select  
  subq_0.c0 as c0
from 
  (select  
        ref_1.student_id4 as c0
      from 
        students3 as ref_0
          left join students3 as ref_1
            left join students as ref_2
              left join students as ref_3
              on ((1<>1))
            on (((ref_3.student_id2 %
-- 498900178
 ref_3.student_id2) 
                  or (ref_2.student_id is not NULL)) 
                or ((ref_1.ttt XOR
-- 1863519112
 ref_1.ttt) 
                  and ((ref_2.student_id >=
-- 484784786
 ref_1.xxxxxxxx) 
                    and ((1<>1)))))
          on (ref_1.ttt &
-- 1856130939
 ref_0.student_id4)
      where (ref_2.student_id |
-- 1351049773
 ref_1.student_id4) 
        or (ref_1.ttt <=
-- 1498664542
 ref_0.xxxxxxxx)) as subq_0
where subq_0.c0 /
-- 1849557795
 VALUES
-- 2051150811
(
    subq_0.c0)