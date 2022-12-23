select  
  90 as c0, 
  ref_8.ttt as c1
from 
  students3 as ref_0
        inner join students as ref_1
              left join students as ref_2
              on ((ref_2.student_id3 !=
-- 829056151
 null) 
                  and ((select xxxxxxxx from students3)
                       MOD
-- 380591486
 (select xxxxxxxx from students3)
                      ))
            right join students as ref_3
            on (ref_1.student_id3 = ref_3.student_id )
          inner join students as ref_4
          on (((select xxxxxxxx from students3)
                   /
-- 52165898
 null) 
              and ((1=1)))
        on (ref_0.xxxxxxxx *
-- 637945550
 ref_0.xxxxxxxx)
      right join students3 as ref_5
          left join students3 as ref_6
            left join students3 as ref_7
              inner join students3 as ref_8
              on (ref_7.ttt <=
-- 431212037
 ref_7.ttt)
            on (ref_6.ttt &&
-- 1582856128
 ref_6.xxxxxxxx)
          on (ref_6.xxxxxxxx *
-- 185402260
 ref_8.student_id4)
        right join students as ref_9
        on ((select student_id4 from students3)
               <
-- 338872657
 ref_8.xxxxxxxx)
      on (ref_8.ttt |
-- 65934396
 ref_6.xxxxxxxx)
    inner join students as ref_10
    on (VALUES
-- 915427417
(
          ref_7.ttt) %
-- 1703387973
 ref_7.xxxxxxxx)
where ref_8.xxxxxxxx is not NULL