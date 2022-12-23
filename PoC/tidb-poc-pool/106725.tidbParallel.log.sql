select  
  subq_0.c2 as c0
from 
  (select  
        ref_3.student_id4 as c0, 
        ref_7.student_id4 as c1, 
        ref_2.student_id2 as c2
      from 
        students as ref_0
                right join students3 as ref_1
                  left join students as ref_2
                  on (ref_2.student_id is not NULL)
                on ((select student_id3 from students)
                       is not NULL)
              inner join students3 as ref_3
              on ((select ttt from students3)
                     /
-- 1585584545
 ref_2.student_id2)
            inner join students3 as ref_4
                inner join students3 as ref_5
                on ((1<>1))
              left join students3 as ref_6
              on (ref_5.ttt =
-- 130901632
 ref_4.student_id4)
            on (ref_2.student_id2 =
-- 393352512
 ref_2.student_id3)
          inner join students3 as ref_7
          on ((1=1))
      where ref_1.xxxxxxxx *
-- 1148830593
 VALUES
-- 1220637267
(
          ref_3.ttt)) as subq_0
where subq_0.c0 ^
-- 827910825
 IS_IPV4
-- 1727451192
(
    subq_0.c2)