select  
  ref_1.xxxxxxxx as c0, 
  ref_2.xxxxxxxx as c1, 
  ref_1.ttt as c2, 
  ref_1.ttt as c3, 
  subq_0.c14 as c4, 
  48 as c5, 
  ref_2.student_id4 as c6
from 
  (select  
            ref_0.student_id as c0, 
            ref_0.student_id as c1, 
            ref_0.student_id3 as c2, 
            ref_0.student_id3 as c3, 
            ref_0.student_id3 as c4, 
            ref_0.student_id2 as c5, 
            ref_0.student_id3 as c6, 
            ref_0.student_id3 as c7, 
            ref_0.student_id2 as c8, 
            (select student_id from students)
               as c9, 
            ref_0.student_id as c10, 
            ref_0.student_id2 as c11, 
            ref_0.student_id3 as c12, 
            ref_0.student_id3 as c13, 
            72 as c14, 
            ref_0.student_id3 as c15, 
            ref_0.student_id3 as c16
          from 
            students as ref_0
          where (null /
-- 1351797369
 (select xxxxxxxx from students3)
                ) 
            or ((1=1))) as subq_0
      inner join students3 as ref_1
        left join students3 as ref_2
        on (ref_2.student_id4 MOD
-- 2137390358
 null)
      on (34 <>
-- 1856669179
 (select xxxxxxxx from students3)
            )
    right join (select  
          ref_3.student_id4 as c0
        from 
          students3 as ref_3
        where ref_3.xxxxxxxx is NULL) as subq_1
    on ((ref_2.ttt XOR
-- 1826620483
 ref_1.xxxxxxxx) 
        and (ref_2.xxxxxxxx *
-- 8936987
 subq_0.c5))
where VALUES
-- 1791559189
(
    ref_1.ttt) ^
-- 962033002
 subq_0.c1