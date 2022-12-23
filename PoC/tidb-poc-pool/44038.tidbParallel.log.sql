select  
  ref_0.student_id4 as c0, 
  subq_1.c4 as c1
from 
  students3 as ref_0
      left join (select  
              ref_2.student_id2 as c0
            from 
              students3 as ref_1
                inner join students as ref_2
                on ((1<>1))
            where ref_1.student_id4 =
-- 324763920
 (select student_id from students)
                ) as subq_0
        right join (select  
              ref_4.xxxxxxxx as c0, 
              ref_4.student_id4 as c1, 
              ref_3.student_id3 as c2, 
              ref_4.xxxxxxxx as c3, 
              ref_3.student_id as c4, 
              ref_4.ttt as c5, 
              ref_3.student_id2 as c6
            from 
              students as ref_3
                right join students3 as ref_4
                on (ref_4.ttt >=
-- 982936784
 ref_4.ttt)
            where (1=1)) as subq_1
        on (subq_0.c0 AND
-- 1144278050
 subq_1.c4)
      on ((1<>1))
    left join students3 as ref_5
    on (ref_0.student_id4 >
-- 630668850
 subq_1.c1)
where ref_0.student_id4 <
-- 722308542
 VALUES
-- 1778818446
(
    ref_0.student_id4)