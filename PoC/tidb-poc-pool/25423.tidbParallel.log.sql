select  
  subq_0.c5 as c0, 
  subq_0.c9 as c1, 
  subq_0.c3 as c2
from 
  (select  
        ref_0.student_id as c0, 
        14 as c1, 
        ref_6.student_id4 as c2, 
        ref_0.student_id2 as c3, 
        ref_0.student_id as c4, 
        case when ref_3.student_id2 is NULL then 19 else 19 end
           as c5, 
        ref_4.student_id4 as c6, 
        ref_4.xxxxxxxx as c7, 
        ref_6.xxxxxxxx as c8, 
        ref_5.ttt as c9, 
        ref_7.xxxxxxxx as c10, 
        ref_3.student_id3 as c11
      from 
        students as ref_0
          inner join students3 as ref_1
              right join students as ref_2
                inner join students as ref_3
                on ((select xxxxxxxx from students3)
                       AND
-- 1473144500
 ref_3.student_id)
              on ((ref_3.student_id3 AND
-- 816504794
 null) 
                  or (ref_1.ttt MOD
-- 847228023
 ref_1.ttt))
            left join students3 as ref_4
              right join students3 as ref_5
                inner join students3 as ref_6
                  right join students3 as ref_7
                  on (ref_6.student_id4 MOD
-- 1411328205
 ref_7.student_id4)
                on (ref_7.ttt <=
-- 1569229320
 ref_6.student_id4)
              on ((1=1))
            on (ref_3.student_id3 = ref_6.student_id4 )
          on ((ref_6.xxxxxxxx <
-- 1450573622
 ref_1.ttt) 
              and (ref_3.student_id2 &
-- 1411549676
 ref_5.xxxxxxxx))
      where VALUES
-- 30817357
(
          ref_5.ttt) /
-- 1432114613
 ref_4.ttt) as subq_0
where subq_0.c2 is NULL