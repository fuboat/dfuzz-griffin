select  
  subq_0.c1 as c0, 
  subq_0.c8 as c1, 
  subq_0.c8 as c2, 
  case when (subq_0.c6 is not NULL) 
      and ((select xxxxxxxx from students3)
           is not NULL) then subq_0.c5 else subq_0.c5 end
     as c3
from 
  (select  
        ref_3.student_id as c0, 
        ref_4.student_id as c1, 
        ref_6.student_id3 as c2, 
        ref_0.student_id3 as c3, 
        ref_2.student_id4 as c4, 
        LEAST
-- 434255174
(
          ref_1.ttt,
          ref_2.xxxxxxxx) as c5, 
        ref_3.student_id2 as c6, 
        ref_2.student_id4 as c7, 
        ref_1.xxxxxxxx as c8, 
        ref_1.xxxxxxxx as c9, 
        ref_1.ttt as c10
      from 
        students as ref_0
          left join students3 as ref_1
            right join students3 as ref_2
                right join students as ref_3
                on (ref_2.student_id4 = ref_3.student_id )
              left join students as ref_4
                left join students3 as ref_5
                  right join students as ref_6
                  on ((1=1))
                on ((1<>1))
              on (ref_6.student_id2 OR
-- 193030291
 ref_2.ttt)
            on (ref_1.student_id4 = ref_5.student_id4 )
          on (ref_3.student_id3 XOR
-- 1464793803
 ref_2.ttt)
      where VALUES
-- 813175425
(
          ref_1.ttt) ^
-- 645457515
 ref_3.student_id2) as subq_0
where subq_0.c8 ||
-- 1501151446
 subq_0.c10