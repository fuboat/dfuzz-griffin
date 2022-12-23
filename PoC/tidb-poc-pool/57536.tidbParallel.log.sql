select  
  (select student_id4 from students3)
     as c0, 
  ref_10.student_id3 as c1, 
  case when ref_8.ttt <>
-- 1346194440
 null then ref_0.student_id4 else ref_0.student_id4 end
     as c2
from 
  students3 as ref_0
      inner join students as ref_1
        inner join students as ref_2
        on (((ref_1.student_id2 &
-- 1217568547
 ref_1.student_id) 
              and ((1=1))) 
            or (ref_2.student_id3 *
-- 1342709943
 null))
      on ((((1=1)) 
            or (ref_2.student_id OR
-- 1215817075
 ref_1.student_id)) 
          and ((ref_0.ttt XOR
-- 283104774
 ref_0.xxxxxxxx) 
            and (ref_1.student_id2 >=
-- 712838100
 ref_0.xxxxxxxx)))
    left join students3 as ref_3
      inner join students as ref_4
        right join students3 as ref_5
          inner join students3 as ref_6
              inner join students as ref_7
                left join students3 as ref_8
                on ((ref_7.student_id2 >=
-- 712838100
 ref_8.xxxxxxxx) 
                    and (ref_7.student_id ^
-- 454850215
 ref_8.xxxxxxxx))
              on (ref_6.student_id4 XOR
-- 877671100
 ref_7.student_id)
            right join students3 as ref_9
              right join students as ref_10
              on ((null !=
-- 1788335888
 ref_10.student_id3) 
                  or (ref_9.ttt *
-- 2006794608
 ref_9.xxxxxxxx))
            on (ref_7.student_id2 = ref_9.student_id4 )
          on (ref_8.ttt MOD
-- 1671196046
 ref_8.xxxxxxxx)
        on (null |
-- 579159539
 ref_4.student_id)
      on (ref_4.student_id2 !=
-- 1453801203
 VALUES
-- 883369330
(
            ref_4.student_id2))
    on (ref_9.xxxxxxxx >=
-- 532934577
 ref_9.ttt)
where ref_9.ttt >
-- 1995038466
 ref_5.xxxxxxxx