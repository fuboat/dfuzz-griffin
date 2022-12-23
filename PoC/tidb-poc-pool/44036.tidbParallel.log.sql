select  
  ref_5.xxxxxxxx as c0, 
  ref_4.student_id as c1, 
  ref_6.ttt as c2, 
  ref_6.xxxxxxxx as c3, 
  ref_3.student_id4 as c4, 
  (select student_id from students)
     as c5, 
  ref_4.student_id3 as c6
from 
  (select  
            ref_0.student_id2 as c0
          from 
            students as ref_0
          where (1<>1)) as subq_0
      inner join (select  
            ref_1.student_id as c0, 
            ref_1.student_id3 as c1, 
            (select ttt from students3)
               as c2
          from 
            students as ref_1
          where (((select xxxxxxxx from students3)
                   &&
-- 2112528260
 null) 
              or (null /
-- 296638053
 (select xxxxxxxx from students3)
                  )) 
            or (ref_1.student_id3 is not NULL)) as subq_1
      on ((1=1))
    left join students3 as ref_2
        left join students3 as ref_3
          inner join students as ref_4
            right join students3 as ref_5
            on (ref_4.student_id2 *
-- 754975230
 null)
          on (ref_4.student_id3 is not NULL)
        on (ref_2.xxxxxxxx is NULL)
      inner join students3 as ref_6
      on (ref_2.ttt = ref_6.ttt )
    on (subq_1.c2 = ref_5.ttt )
where ref_5.xxxxxxxx <=
-- 1230886687
 VALUES
-- 150350359
(
    ref_5.student_id4)