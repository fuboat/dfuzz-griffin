select  
  (select student_id3 from students)
     as c0, 
  subq_0.c5 as c1, 
  case when subq_0.c8 is NULL then subq_0.c1 else subq_0.c1 end
     as c2
from 
  (select  
        ref_0.student_id2 as c0, 
        LENGTH
-- 560318023
(
          ref_1.ttt) as c1, 
        ref_2.student_id4 as c2, 
        ref_3.xxxxxxxx as c3, 
        ref_3.xxxxxxxx as c4, 
        ref_2.xxxxxxxx as c5, 
        ref_2.ttt as c6, 
        ref_1.ttt as c7, 
        ref_0.student_id as c8
      from 
        students as ref_0
          right join students3 as ref_1
            left join students3 as ref_2
              inner join students3 as ref_3
              on (ref_2.xxxxxxxx = ref_3.xxxxxxxx )
            on ((ref_2.ttt is NULL) 
                or (ref_1.student_id4 OR
-- 1369356620
 ref_3.student_id4))
          on (ref_3.ttt >
-- 1197352298
 ref_2.ttt)
      where (ref_0.student_id3 is NULL) 
        or (RIGHT
-- 358625421
(
            ref_1.xxxxxxxx,
            ref_3.ttt) <
-- 706043324
 ref_3.ttt)) as subq_0
where VALUES
-- 1424415507
(
    subq_0.c2) &
-- 317097467
 subq_0.c4