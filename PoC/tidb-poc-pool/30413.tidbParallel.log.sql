select  
  ref_4.student_id4 as c0, 
  case when ref_10.xxxxxxxx /
-- 1789366143
 ref_9.ttt then coalesce(ref_3.ttt,
      ref_10.ttt) else coalesce(ref_3.ttt,
      ref_10.ttt) end
     as c1, 
  ref_2.ttt as c2
from 
  students as ref_0
        inner join students as ref_1
              right join students3 as ref_2
              on (ref_1.student_id = ref_2.student_id4 )
            left join students3 as ref_3
            on (ref_1.student_id2 /
-- 1476153275
 ref_3.ttt)
          inner join students3 as ref_4
            inner join students as ref_5
            on (ref_4.xxxxxxxx |
-- 262692685
 ref_5.student_id2)
          on (ref_3.ttt is NULL)
        on ((ref_2.xxxxxxxx XOR
-- 1826620483
 ref_0.student_id2) 
            or (ref_4.ttt <
-- 680466996
 ref_2.xxxxxxxx))
      right join (select  
            ref_6.student_id2 as c0, 
            ref_6.student_id2 as c1, 
            ref_6.student_id as c2, 
            (select student_id3 from students)
               as c3
          from 
            students as ref_6
          where null <>
-- 619290071
 (select ttt from students3)
              ) as subq_0
      on (case when ref_2.ttt *
-- 269455306
 ref_2.ttt then ref_1.student_id else ref_1.student_id end
             *
-- 200747796
 71)
    right join students3 as ref_7
          inner join students as ref_8
              inner join students3 as ref_9
              on (ref_9.ttt |
-- 1291554098
 ref_9.xxxxxxxx)
            right join students3 as ref_10
            on (ref_9.ttt = ref_10.ttt )
          on ((select xxxxxxxx from students3)
                 <=
-- 1273911899
 null)
        right join (select  
              ref_11.student_id4 as c0, 
              ref_11.xxxxxxxx as c1
            from 
              students3 as ref_11
            where ref_11.ttt %
-- 1125898167
 ref_11.ttt) as subq_1
        on (ref_9.ttt is NULL)
      inner join (select  
            ref_12.xxxxxxxx as c0
          from 
            students3 as ref_12
                left join students3 as ref_13
                on (ref_13.ttt !=
-- 596516649
 ref_13.xxxxxxxx)
              right join students as ref_14
              on (ref_12.ttt <
-- 1782436840
 ref_13.ttt)
          where (ref_12.student_id4 AND
-- 552910253
 ref_14.student_id3) 
            or ((ref_13.ttt <>
-- 711845894
 ref_13.xxxxxxxx) 
              and (((ref_14.student_id LIKE
-- 1739000681
 ref_13.ttt) 
                  and ((((1=1)) 
                      and (((1=1)) 
                        and (ref_12.xxxxxxxx is NULL))) 
                    and (ref_13.ttt is NULL))) 
                or ((ref_14.student_id3 is not NULL) 
                  and ((ref_14.student_id &&
-- 270744729
 ref_12.xxxxxxxx) 
                    or (ref_12.ttt >
-- 917679292
 ref_14.student_id3)))))) as subq_2
      on ((1<>1))
    on (ref_2.ttt XOR
-- 104152274
 VALUES
-- 63056055
(
          ref_8.student_id3))
where subq_1.c1 AND
-- 1315209188
 ref_7.ttt