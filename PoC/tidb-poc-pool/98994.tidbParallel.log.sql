select  
  ref_3.ttt as c0, 
  ref_1.student_id4 as c1, 
  ref_3.student_id4 as c2, 
  ref_1.ttt as c3, 
  ref_0.ttt as c4, 
  ref_6.student_id3 as c5, 
  75 as c6
from 
  students3 as ref_0
        inner join students3 as ref_1
          inner join students3 as ref_2
            left join students3 as ref_3
            on (ref_2.ttt = ref_3.ttt )
          on (ref_1.xxxxxxxx = ref_2.xxxxxxxx )
        on (ref_2.student_id4 <=
-- 1369321801
 ref_1.ttt)
      left join (select  
            ref_5.xxxxxxxx as c0, 
            ref_5.student_id4 as c1, 
            ref_5.student_id4 as c2, 
            ref_4.ttt as c3, 
            ref_5.student_id4 as c4, 
            ref_4.xxxxxxxx as c5, 
            ref_5.xxxxxxxx as c6, 
            ref_4.xxxxxxxx as c7, 
            ref_4.xxxxxxxx as c8, 
            ref_4.xxxxxxxx as c9, 
            ref_4.ttt as c10, 
            ref_4.ttt as c11, 
            (select student_id from students)
               as c12, 
            ref_4.xxxxxxxx as c13, 
            ref_5.xxxxxxxx as c14, 
            ref_4.ttt as c15
          from 
            students3 as ref_4
              inner join students3 as ref_5
              on ((ref_4.student_id4 XOR
-- 309198987
 ref_4.ttt) 
                  or (ref_5.ttt /
-- 1275373743
 ref_4.student_id4))
          where ref_5.xxxxxxxx is NULL) as subq_0
      on (ref_1.xxxxxxxx = subq_0.c0 )
    right join students as ref_6
    on (ref_2.student_id4 = ref_6.student_id )
where (case when ref_2.student_id4 OR
-- 1877565100
 coalesce(ref_2.ttt,
          subq_0.c15) then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
       >=
-- 1137949908
 ref_6.student_id3) 
  or (((VALUES
-- 1923933022
(
          subq_0.c5) /
-- 1960709859
 subq_0.c13) 
      or ((ref_2.xxxxxxxx >=
-- 1137949908
 ref_2.student_id4) 
        and (ref_1.ttt !=
-- 1649760492
 subq_0.c7))) 
    and ((EXISTS (
        select  
            ref_0.ttt as c0, 
            ref_1.xxxxxxxx as c1
          from 
            students as ref_7
          where (1<>1))) 
      and (subq_0.c15 *
-- 269455306
 ref_1.ttt)))