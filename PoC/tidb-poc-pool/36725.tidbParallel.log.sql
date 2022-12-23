select  
  subq_0.c1 as c0, 
  case when EXISTS (
      select  
          ref_4.student_id as c0
        from 
          students as ref_4
        where (1=1)) then subq_0.c1 else subq_0.c1 end
     as c1
from 
  (select  
        ref_1.student_id2 as c0, 
        ref_0.student_id4 as c1, 
        (select student_id2 from students)
           as c2, 
        ref_3.ttt as c3, 
        ref_0.ttt as c4, 
        ref_3.student_id4 as c5, 
        ref_3.student_id4 as c6
      from 
        students3 as ref_0
          inner join students as ref_1
            right join students3 as ref_2
              right join students3 as ref_3
              on (ref_2.ttt = ref_3.ttt )
            on (ref_2.xxxxxxxx <
-- 1034949299
 ref_3.xxxxxxxx)
          on (ref_3.ttt is NULL)
      where ((1=1)) 
        or ((1<>1))) as subq_0
where VALUES
-- 588965557
(
    subq_0.c1) MOD
-- 2137390358
 subq_0.c0