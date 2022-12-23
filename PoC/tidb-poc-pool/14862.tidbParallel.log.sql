select  
  INSTR
-- 365628097
(
    13,
    subq_0.c2) as c0, 
  subq_0.c10 as c1
from 
  (select  
        ref_0.ttt as c0, 
        ref_2.student_id2 as c1, 
        ref_3.ttt as c2, 
        ref_3.student_id4 as c3, 
        ref_2.student_id as c4, 
        ref_2.student_id3 as c5, 
        ref_3.ttt as c6, 
        ref_2.student_id2 as c7, 
        FIND_IN_SET
-- 7829686
(
          ref_1.student_id,
          ref_3.ttt) as c8, 
        VALUES
-- 1236224158
(
          ref_3.ttt) as c9, 
        INET_ATON
-- 1981711471
(
          ref_0.xxxxxxxx) as c10
      from 
        students3 as ref_0
          left join students as ref_1
              left join students as ref_2
              on (null %
-- 478003884
 ref_1.student_id2)
            right join students3 as ref_3
            on (ref_1.student_id2 %
-- 147893565
 ref_3.xxxxxxxx)
          on ((select xxxxxxxx from students3)
                 is not NULL)
      where ref_1.student_id LIKE
-- 1065569095
 ref_0.xxxxxxxx) as subq_0
where (subq_0.c9 !=
-- 466424865
 coalesce(subq_0.c4,
      subq_0.c1)) 
  or (subq_0.c6 ||
-- 2083972148
 subq_0.c9)