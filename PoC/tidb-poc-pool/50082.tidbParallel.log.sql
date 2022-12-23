select  
  (select student_id from students)
     as c0
from 
  students as ref_0
            left join students3 as ref_1
                left join students3 as ref_2
                  left join students as ref_3
                  on ((1<>1))
                on (ref_3.student_id2 <=
-- 1963071007
 ref_3.student_id)
              left join students as ref_4
              on ((1=1))
            on ((ref_2.ttt <>
-- 1272974217
 ref_2.xxxxxxxx) 
                and (ref_2.ttt %
-- 1645219606
 ref_4.student_id2))
          inner join students as ref_5
          on (ref_1.ttt AND
-- 738197336
 ref_4.student_id)
        inner join students as ref_6
        on (ref_0.student_id is not NULL)
      left join (select  
            ref_7.student_id2 as c0, 
            ref_7.student_id2 as c1, 
            ref_7.student_id3 as c2, 
            ref_7.student_id as c3, 
            ref_7.student_id2 as c4, 
            ref_7.student_id2 as c5, 
            47 as c6, 
            ref_7.student_id3 as c7, 
            ref_7.student_id as c8, 
            ref_7.student_id3 as c9, 
            ref_7.student_id2 as c10, 
            ref_7.student_id as c11, 
            ref_7.student_id2 as c12, 
            ref_7.student_id as c13
          from 
            students as ref_7
          where (ref_7.student_id2 is not NULL) 
            and ((1=1))) as subq_0
      on (subq_0.c13 <>
-- 1005913971
 ref_0.student_id)
    left join students as ref_8
    on (nullif(ref_1.student_id4,
          ref_8.student_id2) is not NULL)
where (ref_1.xxxxxxxx is NULL) 
  and (((ref_2.xxxxxxxx &
-- 29171771
 VALUES
-- 1984988231
(
          subq_0.c12)) 
      or (ref_2.ttt =
-- 1591031706
 ref_1.student_id4)) 
    and (ref_1.ttt MOD
-- 133729022
 ref_2.ttt))