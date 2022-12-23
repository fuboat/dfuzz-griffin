select  
  subq_0.c1 as c0, 
  subq_0.c6 as c1
from 
  (select  
        ref_0.student_id4 as c0, 
        ref_6.student_id4 as c1, 
        ref_3.student_id2 as c2, 
        ref_5.xxxxxxxx as c3, 
        ref_1.ttt as c4, 
        ref_7.xxxxxxxx as c5, 
        ref_1.xxxxxxxx as c6, 
        ref_3.student_id as c7, 
        ref_3.student_id3 as c8, 
        ref_5.ttt as c9, 
        62 as c10, 
        ref_5.ttt as c11
      from 
        students3 as ref_0
              left join students3 as ref_1
                left join students as ref_2
                on (ref_1.student_id4 = ref_2.student_id )
              on (ref_0.student_id4 is NULL)
            inner join students as ref_3
            on (ref_1.xxxxxxxx /
-- 1432114613
 ref_0.ttt)
          right join students3 as ref_4
                inner join students3 as ref_5
                on (ref_4.student_id4 is NULL)
              inner join students3 as ref_6
              on (ref_4.ttt <=
-- 745425661
 ref_4.ttt)
            left join students3 as ref_7
            on (ref_4.xxxxxxxx <>
-- 1065103348
 ref_7.ttt)
          on (ref_0.student_id4 = ref_5.student_id4 )
      where (ref_4.student_id4 is not NULL) 
        or ((1<>1))) as subq_0
where VALUES
-- 2070199088
(
    subq_0.c6) OR
-- 1369356620
 subq_0.c0