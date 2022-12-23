select  
  subq_0.c4 as c0, 
  subq_0.c3 as c1, 
  subq_0.c6 as c2, 
  subq_0.c0 as c3, 
  case when (1<>1) then subq_0.c4 else subq_0.c4 end
     as c4, 
  62 as c5
from 
  (select  
        ref_0.ttt as c0, 
        93 as c1, 
        ref_1.student_id4 as c2, 
        ref_1.xxxxxxxx as c3, 
        ref_2.student_id2 as c4, 
        ref_1.student_id4 as c5, 
        ref_2.student_id2 as c6, 
        ref_1.xxxxxxxx as c7, 
        ref_0.ttt as c8, 
        (select student_id4 from students3)
           as c9
      from 
        students3 as ref_0
            inner join students3 as ref_1
              inner join students as ref_2
              on (ref_1.student_id4 = ref_2.student_id )
            on (ref_0.ttt = ref_1.ttt )
          right join students as ref_3
              right join students as ref_4
              on (((1<>1)) 
                  and (ref_3.student_id2 &
-- 1703387973
 (select ttt from students3)
                      ))
            inner join students3 as ref_5
            on (ref_4.student_id3 = ref_5.student_id4 )
          on (ref_0.student_id4 = ref_3.student_id )
      where ref_3.student_id2 OR
-- 1392042210
 ref_0.ttt) as subq_0
where nullif(subq_0.c4,
    VALUES
-- 1732499486
(
      subq_0.c6)) ^
-- 41733544
 subq_0.c5