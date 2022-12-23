select  
  ref_9.ttt as c0
from 
  students as ref_0
    inner join students as ref_1
          inner join students3 as ref_2
            inner join students3 as ref_3
            on (ref_3.ttt <>
-- 585671331
 ref_3.xxxxxxxx)
          on (ref_3.ttt AND
-- 2105739665
 ref_2.xxxxxxxx)
        right join students3 as ref_4
            inner join students as ref_5
            on (ref_4.ttt MOD
-- 1411955571
 ref_4.student_id4)
          inner join students3 as ref_6
            inner join students as ref_7
            on (ref_6.xxxxxxxx LIKE
-- 36475490
 ref_7.student_id3)
          on (ref_4.student_id4 = ref_7.student_id )
        on ((select xxxxxxxx from students3)
               is not NULL)
      left join students3 as ref_8
        right join students3 as ref_9
          right join (select  
                ref_10.student_id as c0, 
                ref_10.student_id as c1, 
                4 as c2, 
                ref_10.student_id2 as c3, 
                ref_10.student_id2 as c4
              from 
                students as ref_10
              where (select xxxxxxxx from students3)
                   AND
-- 242441532
 (select ttt from students3)
                  ) as subq_0
          on (ref_9.student_id4 = subq_0.c0 )
        on (((subq_0.c0 ||
-- 1882696246
 ref_9.ttt) 
              and (((ref_8.ttt &&
-- 1258869009
 subq_0.c0) 
                  and (subq_0.c2 !=
-- 1570345360
 ref_8.student_id4)) 
                or (ref_9.ttt AND
-- 584081244
 subq_0.c4))) 
            and (ref_8.xxxxxxxx >
-- 1116128810
 ref_8.xxxxxxxx))
      on (ref_4.xxxxxxxx is not NULL)
    on (ref_6.ttt %
-- 1202674710
 ref_2.xxxxxxxx)
where (null %
-- 637292950
 VALUES
-- 728271816
(
      ref_2.xxxxxxxx)) 
  or (null <
-- 261022407
 subq_0.c3)