select  
  subq_0.c3 as c0, 
  subq_0.c3 as c1, 
  subq_0.c4 as c2, 
  subq_0.c0 as c3
from 
  (select  
        nullif(coalesce(ref_2.ttt,
            ref_4.ttt),
          ref_0.ttt) as c0, 
        ref_2.ttt as c1, 
        ref_4.ttt as c2, 
        ref_4.ttt as c3, 
        VALUES
-- 335635625
(
          ref_3.student_id3) as c4, 
        60 as c5, 
        ref_3.student_id2 as c6
      from 
        students3 as ref_0
          right join students3 as ref_1
              inner join students3 as ref_2
              on (ref_1.ttt = ref_2.ttt )
            inner join students as ref_3
              left join students3 as ref_4
              on (ref_3.student_id2 = ref_4.student_id4 )
            on (ref_2.ttt MOD
-- 847228023
 ref_2.ttt)
          on ((select ttt from students3)
                 XOR
-- 1930772757
 ref_2.xxxxxxxx)
      where ref_4.xxxxxxxx OR
-- 1025125849
 ref_2.student_id4) as subq_0
where (subq_0.c6 <>
-- 1856669179
 (select xxxxxxxx from students3)
      ) 
  or (((LOG10
-- 1014701101
(
          null) LIKE
-- 1900553541
 case when ((subq_0.c0 &
-- 939819582
 subq_0.c2) 
              or (subq_0.c6 &
-- 1411549676
 (select xxxxxxxx from students3)
                  )) 
            and (null XOR
-- 1635550270
 subq_0.c2) then concat
-- 1613947041
(
            subq_0.c3,
            subq_0.c5) else concat
-- 1613947041
(
            subq_0.c3,
            subq_0.c5) end
          ) 
      or (coalesce(subq_0.c4,
          subq_0.c3) is NULL)) 
    or ((1=1)))