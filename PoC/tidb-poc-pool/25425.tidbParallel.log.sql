select  
  subq_0.c2 as c0
from 
  (select  
        ref_2.xxxxxxxx as c0, 
        ref_2.xxxxxxxx as c1, 
        ref_0.ttt as c2, 
        ref_3.ttt as c3, 
        22 as c4
      from 
        students3 as ref_0
              inner join students3 as ref_1
                  inner join students3 as ref_2
                  on (ref_2.ttt !=
-- 1278893608
 ref_2.xxxxxxxx)
                right join students3 as ref_3
                on ((72 is NULL) 
                    or (ref_2.student_id4 <=
-- 1002934134
 (select ttt from students3)
                        ))
              on ((1<>1))
            inner join students as ref_4
              right join students3 as ref_5
              on (ref_5.xxxxxxxx *
-- 1980263431
 ref_5.xxxxxxxx)
            on (ref_5.ttt <
-- 1600371097
 ref_4.student_id)
          right join students3 as ref_6
              inner join students3 as ref_7
              on (ref_6.student_id4 <>
-- 1875036381
 ref_6.ttt)
            left join students3 as ref_8
            on (ref_6.xxxxxxxx &
-- 1807181353
 25)
          on (ref_1.ttt >
-- 249322792
 ref_1.student_id4)
      where ref_8.ttt &
-- 1908636548
 VALUES
-- 649364334
(
          ref_7.xxxxxxxx)) as subq_0
where (subq_0.c2 is NULL) 
  or (subq_0.c4 ^
-- 323537084
 subq_0.c4)