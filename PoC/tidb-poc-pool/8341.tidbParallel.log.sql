select  
  subq_0.c0 as c0, 
  subq_0.c4 as c1, 
  json_object
-- 794532124
(
    subq_0.c4,
    subq_0.c1) as c2, 
  subq_0.c1 as c3, 
  subq_0.c5 as c4
from 
  (select  
        ref_1.ttt as c0, 
        ref_1.ttt as c1, 
        ref_1.xxxxxxxx as c2, 
        ref_1.xxxxxxxx as c3, 
        ref_0.student_id3 as c4, 
        ref_1.student_id4 as c5, 
        (select ttt from students3)
           as c6
      from 
        students as ref_0
          inner join students3 as ref_1
          on (ref_1.ttt AND
-- 1209026776
 ref_1.xxxxxxxx)
      where (select ttt from students3)
           *
-- 1630692812
 ref_1.student_id4) as subq_0
where (EXISTS (
    select  
        ref_8.xxxxxxxx as c0, 
        ref_3.student_id4 as c1, 
        ref_5.student_id2 as c2, 
        ref_2.student_id3 as c3, 
        ref_5.student_id as c4, 
        ref_8.xxxxxxxx as c5, 
        ref_5.student_id3 as c6, 
        ref_6.ttt as c7, 
        ref_2.student_id2 as c8, 
        ref_7.student_id4 as c9, 
        ref_8.ttt as c10, 
        ref_3.ttt as c11, 
        ref_3.xxxxxxxx as c12, 
        ref_6.ttt as c13, 
        subq_0.c5 as c14
      from 
        students as ref_2
              inner join students3 as ref_3
              on (ref_2.student_id3 LIKE
-- 1738912494
 subq_0.c5)
            inner join students3 as ref_4
                  inner join students as ref_5
                  on (subq_0.c3 is not NULL)
                right join students3 as ref_6
                on (subq_0.c1 >
-- 489095609
 subq_0.c3)
              inner join students3 as ref_7
              on (subq_0.c2 XOR
-- 617983534
 (select xxxxxxxx from students3)
                    )
            on (ref_7.xxxxxxxx OR
-- 998256876
 (select xxxxxxxx from students3)
                  )
          left join students3 as ref_8
          on (ref_3.xxxxxxxx >=
-- 1571851391
 subq_0.c0)
      where coalesce(VALUES
-- 1976594918
(
            ref_4.student_id4),
          ref_4.ttt) &
-- 2115699927
 ref_7.ttt)) 
  and (subq_0.c0 <
-- 2002144529
 subq_0.c3)