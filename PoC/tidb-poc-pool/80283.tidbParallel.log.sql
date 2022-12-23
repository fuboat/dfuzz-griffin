select  
  ref_9.student_id as c0, 
  ref_7.student_id2 as c1, 
  ref_7.student_id2 as c2, 
  ref_9.student_id3 as c3, 
  ref_9.student_id as c4, 
  ref_9.student_id as c5, 
  ref_3.student_id2 as c6, 
  47 as c7, 
  ref_6.student_id3 as c8
from 
  (select  
            ref_0.student_id3 as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id3 as c2, 
            ref_0.student_id3 as c3, 
            ref_0.student_id as c4
          from 
            students as ref_0
          where ((ref_0.student_id ||
-- 2080600169
 ref_0.student_id3) 
              or (ref_0.student_id2 <
-- 587705767
 null)) 
            and ((select xxxxxxxx from students3)
                 ^
-- 1385367623
 (select xxxxxxxx from students3)
                )) as subq_0
      left join students3 as ref_1
        inner join students3 as ref_2
            inner join students as ref_3
              inner join students3 as ref_4
              on ((ref_4.ttt <
-- 328443677
 ref_4.ttt) 
                  or (ref_4.ttt |
-- 1450123899
 ref_4.xxxxxxxx))
            on (ref_2.student_id4 is NULL)
          inner join students as ref_5
            right join students as ref_6
            on (ref_6.student_id3 <=
-- 2027921911
 (select ttt from students3)
                  )
          on (ref_5.student_id2 MOD
-- 1842843533
 ref_2.ttt)
        on (ref_1.ttt = ref_4.ttt )
      on (ref_6.student_id3 OR
-- 1210812207
 coalesce(ref_4.xxxxxxxx,
            ref_2.xxxxxxxx))
    right join students as ref_7
      left join students as ref_8
        right join students as ref_9
        on ((select xxxxxxxx from students3)
               AND
-- 1826652348
 (select ttt from students3)
              )
      on (ref_7.student_id3 = ref_8.student_id )
    on (ref_1.xxxxxxxx &
-- 1915968035
 ref_1.ttt)
where ((ref_4.xxxxxxxx <
-- 283822651
 VALUES
-- 862665845
(
        ref_4.ttt)) 
    or ((ref_5.student_id is NULL) 
      or (ref_7.student_id3 <>
-- 272313407
 ref_2.ttt))) 
  or (ref_4.ttt <
-- 1365446563
 ref_2.xxxxxxxx)