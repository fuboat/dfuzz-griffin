select  
  subq_0.c0 as c0
from 
  (select  
        ref_1.student_id4 as c0, 
        ref_5.ttt as c1, 
        ref_3.ttt as c2
      from 
        students as ref_0
                right join students3 as ref_1
                  left join students3 as ref_2
                  on (ref_2.student_id4 <
-- 1398295499
 ref_1.ttt)
                on (ref_1.xxxxxxxx <
-- 1450573622
 ref_2.xxxxxxxx)
              inner join students3 as ref_3
              on (ref_0.student_id3 is not NULL)
            inner join students as ref_4
            on ((ref_2.xxxxxxxx <>
-- 1069755936
 ref_2.ttt) 
                or ((select ttt from students3)
                     ^
-- 1001089438
 ref_1.ttt))
          right join students3 as ref_5
            right join students3 as ref_6
              right join students as ref_7
              on (((1=1)) 
                  and (ref_7.student_id2 <>
-- 1850952926
 ref_7.student_id2))
            on (ref_6.xxxxxxxx &&
-- 1610120709
 (select ttt from students3)
                  )
          on (ref_1.student_id4 = ref_6.student_id4 )
      where ref_4.student_id2 OR
-- 1874799051
 JSON_QUOTE
-- 1930334779
(
          case when (ref_5.xxxxxxxx MOD
-- 1186631626
 (select student_id from students)
                  ) 
              or ((ref_3.student_id4 &&
-- 221558440
 ref_4.student_id2) 
                and (ref_5.xxxxxxxx !=
-- 233665123
 ref_7.student_id)) then ref_5.xxxxxxxx else ref_5.xxxxxxxx end
            )) as subq_0
where subq_0.c1 %
-- 1125898167
 subq_0.c2