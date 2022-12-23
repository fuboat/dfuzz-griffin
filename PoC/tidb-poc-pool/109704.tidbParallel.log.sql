select  
  case when subq_0.c1 /
-- 1432114613
 subq_0.c4 then subq_0.c1 else subq_0.c1 end
     as c0, 
  ref_0.student_id2 as c1, 
  subq_0.c8 as c2
from 
  students as ref_0
    left join (select  
          ref_2.student_id4 as c0, 
          ref_1.xxxxxxxx as c1, 
          ref_1.ttt as c2, 
          ref_2.xxxxxxxx as c3, 
          ref_2.ttt as c4, 
          (select student_id2 from students)
             as c5, 
          ref_1.ttt as c6, 
          ref_1.xxxxxxxx as c7, 
          ref_1.xxxxxxxx as c8
        from 
          students3 as ref_1
            inner join students3 as ref_2
              inner join students as ref_3
              on (ref_2.student_id4 = ref_3.student_id )
            on (ref_1.ttt is not NULL)
        where (ref_2.student_id4 =
-- 719346228
 ref_2.ttt) 
          and (ref_3.student_id3 <=
-- 1238433452
 ref_1.xxxxxxxx)) as subq_0
    on (subq_0.c7 XOR
-- 1675518157
 subq_0.c6)
where VALUES
-- 917073764
(
    ref_0.student_id2) %
-- 1059961393
 subq_0.c2