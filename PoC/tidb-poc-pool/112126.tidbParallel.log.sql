select  
  ref_0.ttt as c0, 
  30 as c1, 
  ref_0.xxxxxxxx as c2, 
  ref_0.xxxxxxxx as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5
from 
  students3 as ref_0
    left join (select  
          ref_3.student_id3 as c0
        from 
          students3 as ref_1
              inner join students as ref_2
              on (ref_1.student_id4 = ref_2.student_id )
            right join students as ref_3
              right join students3 as ref_4
                right join students as ref_5
                on (ref_5.student_id2 <=
-- 1062161526
 ref_4.xxxxxxxx)
              on (ref_5.student_id &
-- 644328273
 ref_4.xxxxxxxx)
            on (((ref_2.student_id3 ^
-- 1114620326
 ref_3.student_id3) 
                  and (ref_1.ttt ||
-- 430344440
 ref_4.ttt)) 
                or ((select student_id from students)
                     =
-- 382202658
 ref_2.student_id3))
        where EXISTS (
          select  
              ref_4.student_id4 as c0
            from 
              students3 as ref_6
                  inner join students as ref_7
                  on (ref_1.xxxxxxxx <=
-- 1777781745
 ref_4.xxxxxxxx)
                inner join students as ref_8
                on ((1=1))
            where ((1=1)) 
              or (ref_3.student_id2 is NULL))) as subq_0
    on (ref_0.xxxxxxxx <
-- 273065737
 ref_0.xxxxxxxx)
where case when subq_0.c0 /
-- 1162528928
 SUBDATE
-- 1873651383
(
        VALUES
-- 841651693
(
          ref_0.ttt),
        ref_0.student_id4) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
     ||
-- 1993670729
 subq_0.c0