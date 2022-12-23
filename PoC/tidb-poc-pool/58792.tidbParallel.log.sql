select  
  subq_0.c2 as c0, 
  subq_0.c13 as c1, 
  case when subq_0.c6 *
-- 1408492692
 subq_0.c12 then subq_0.c2 else subq_0.c2 end
     as c2, 
  subq_0.c1 as c3, 
  subq_0.c7 as c4
from 
  (select  
        66 as c0, 
        (select student_id from students)
           as c1, 
        ref_0.student_id as c2, 
        ref_1.student_id4 as c3, 
        case when ref_2.student_id OR
-- 444843023
 ref_1.ttt then ref_0.student_id2 else ref_0.student_id2 end
           as c4, 
        ref_0.student_id2 as c5, 
        case when ref_0.student_id3 %
-- 1199709539
 ref_2.student_id3 then 97 else 97 end
           as c6, 
        ref_0.student_id as c7, 
        ref_1.ttt as c8, 
        (select ttt from students3)
           as c9, 
        ref_1.xxxxxxxx as c10, 
        coalesce(ref_1.ttt,
          ref_1.ttt) as c11, 
        ref_2.student_id as c12, 
        VALUES
-- 383986452
(
          ref_1.ttt) as c13
      from 
        students as ref_0
          left join students3 as ref_1
            left join students as ref_2
            on ((1<>1))
          on (ref_1.ttt OR
-- 1430304607
 ref_1.ttt)
      where ref_1.xxxxxxxx &&
-- 180728634
 ref_1.ttt) as subq_0
where subq_0.c12 &
-- 260391565
 subq_0.c13