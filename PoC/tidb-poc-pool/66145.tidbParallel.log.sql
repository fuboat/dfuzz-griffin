select  
  subq_0.c7 as c0, 
  nullif((select ttt from students3)
      ,
    LOG
-- 1278582102
(
      subq_0.c4)) as c1, 
  (select student_id2 from students)
     as c2
from 
  (select  
        ref_0.student_id as c0, 
        ref_3.ttt as c1, 
        ref_0.student_id2 as c2, 
        ref_3.ttt as c3, 
        case when (ref_3.student_id4 =
-- 249322792
 (select xxxxxxxx from students3)
                ) 
            or ((select ttt from students3)
                 <>
-- 2014020105
 ref_0.student_id) then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
           as c4, 
        ref_1.student_id4 as c5, 
        ref_3.xxxxxxxx as c6, 
        ref_2.ttt as c7
      from 
        students as ref_0
              right join students3 as ref_1
              on (ref_1.ttt XOR
-- 299296727
 ref_1.ttt)
            left join students3 as ref_2
            on ((1<>1))
          right join students3 as ref_3
          on (ref_0.student_id = ref_3.student_id4 )
      where ref_0.student_id is NULL) as subq_0
where ((select student_id4 from students3)
       =
-- 1990377500
 subq_0.c2) 
  or ((subq_0.c6 <=
-- 638055389
 subq_0.c2) 
    and (VALUES
-- 1332707537
(
        subq_0.c0) is NULL))