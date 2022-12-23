select  
  (select student_id4 from students3)
     as c0, 
  subq_1.c0 as c1, 
  ref_1.student_id3 as c2, 
  ref_2.ttt as c3, 
  ref_2.student_id4 as c4, 
  ref_1.student_id as c5
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_0.ttt as c1, 
            ref_0.ttt as c2
          from 
            students3 as ref_0
          where ref_0.xxxxxxxx is NULL) as subq_0
      right join students as ref_1
      on (ref_1.student_id3 %
-- 412776091
 ref_1.student_id)
    inner join students3 as ref_2
        inner join students as ref_3
        on ((ref_2.xxxxxxxx LIKE
-- 1433102829
 ref_2.ttt) 
            and ((ref_2.ttt is NULL) 
              or (ref_2.xxxxxxxx MOD
-- 1665204916
 ref_2.ttt)))
      right join (select  
            ref_4.xxxxxxxx as c0
          from 
            students3 as ref_4
          where (ref_4.xxxxxxxx MOD
-- 1874799051
 (select xxxxxxxx from students3)
                ) 
            or (ref_4.student_id4 !=
-- 35005211
 ref_4.xxxxxxxx)) as subq_1
      on (subq_1.c0 >=
-- 1415505363
 subq_1.c0)
    on (VALUES
-- 2070199088
(
          ref_3.student_id2) <=
-- 2113903881
 ref_1.student_id)
where ref_3.student_id XOR
-- 1899058025
 ref_3.student_id3