select  
  (select ttt from students3)
     as c0, 
  ref_2.student_id2 as c1, 
  ref_12.student_id3 as c2, 
  subq_0.c1 as c3, 
  ref_12.student_id3 as c4
from 
  students as ref_0
      left join (select  
            ref_1.student_id as c0, 
            ref_1.student_id2 as c1
          from 
            students as ref_1
          where (1=1)) as subq_0
      on (ref_0.student_id2 = subq_0.c0 )
    inner join students as ref_2
          inner join students3 as ref_3
            inner join students3 as ref_4
            on (ref_3.xxxxxxxx = ref_4.xxxxxxxx )
          on ((ref_4.ttt is not NULL) 
              or (ref_3.ttt ^
-- 941883880
 ref_3.ttt))
        right join students as ref_5
        on (ref_2.student_id = ref_5.student_id )
      right join students3 as ref_6
          left join students as ref_7
                right join students3 as ref_8
                on (ref_8.ttt ^
-- 941883880
 ref_8.ttt)
              inner join students as ref_9
                inner join students as ref_10
                on ((ref_9.student_id3 XOR
-- 804798971
 (select xxxxxxxx from students3)
                        ) 
                    and ((1=1)))
              on ((((ref_8.xxxxxxxx &
-- 201412843
 ref_10.student_id3) 
                      and ((1=1))) 
                    or (ref_8.ttt &
-- 176928911
 ref_8.xxxxxxxx)) 
                  and ((1=1)))
            left join students as ref_11
            on (ref_8.ttt <
-- 1333726965
 ref_11.student_id)
          on ((ref_9.student_id2 !=
-- 647722663
 ref_10.student_id3) 
              and (ref_8.ttt MOD
-- 1326254146
 ref_6.ttt))
        left join students as ref_12
                inner join students as ref_13
                  inner join students as ref_14
                  on ((1=1))
                on (((select ttt from students3)
                         XOR
-- 1431399260
 null) 
                    or ((1=1)))
              inner join students as ref_15
              on (ref_13.student_id <=
-- 1485039129
 (select ttt from students3)
                    )
            right join students as ref_16
            on (ref_15.student_id2 = ref_16.student_id )
          left join students3 as ref_17
            right join students as ref_18
            on ((select student_id from students)
                   &&
-- 1941754140
 ref_18.student_id2)
          on (ref_12.student_id = ref_18.student_id )
        on (ref_14.student_id3 <=
-- 1485039129
 ref_6.ttt)
      on ((ref_3.xxxxxxxx >
-- 2123100731
 ref_17.xxxxxxxx) 
          and (ref_3.ttt &
-- 176928911
 ref_8.xxxxxxxx))
    on (ref_0.student_id2 = ref_13.student_id )
where ref_17.ttt <>
-- 1118791958
 case when ref_4.ttt |
-- 2095255472
 ref_9.student_id3 then VALUES
-- 709248977
(
      ref_8.ttt) else VALUES
-- 709248977
(
      ref_8.ttt) end
    