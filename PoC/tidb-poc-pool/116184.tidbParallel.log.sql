select  
  (select student_id3 from students)
     as c0, 
  ref_0.xxxxxxxx as c1, 
  ref_3.student_id2 as c2
from 
  students3 as ref_0
        right join students3 as ref_1
        on (ref_1.student_id4 is not NULL)
      left join students as ref_2
          left join students as ref_3
          on ((select ttt from students3)
                 XOR
-- 559401230
 (select ttt from students3)
                )
        right join students3 as ref_4
            right join students3 as ref_5
            on (ref_4.ttt LIKE
-- 1009415262
 ref_4.student_id4)
          right join students3 as ref_6
                  inner join students as ref_7
                  on (ref_6.student_id4 = ref_7.student_id )
                inner join students3 as ref_8
                on ((1=1))
              inner join students as ref_9
              on ((select xxxxxxxx from students3)
                     &
-- 1378008842
 ref_8.ttt)
            inner join students as ref_10
              right join students3 as ref_11
                  inner join students as ref_12
                  on (ref_11.ttt =
-- 1950627365
 ref_11.xxxxxxxx)
                right join students as ref_13
                on (ref_12.student_id3 is NULL)
              on (ref_11.ttt /
-- 1136968674
 ref_11.ttt)
            on (((1<>1)) 
                or (ref_6.ttt |
-- 1090774611
 ref_10.student_id3))
          on ((1<>1))
        on (ref_11.student_id4 is NULL)
      on (ref_0.student_id4 = ref_12.student_id )
    inner join (select  
            ref_14.student_id as c0
          from 
            students as ref_14
          where (select ttt from students3)
               &
-- 327350406
 null) as subq_0
      right join students as ref_15
          left join students3 as ref_16
          on (ref_16.ttt =
-- 313852831
 ref_16.ttt)
        inner join students as ref_17
        on ((ref_15.student_id3 is NULL) 
            or ((ref_15.student_id2 <
-- 164116154
 ref_15.student_id2) 
              or (((ref_16.xxxxxxxx <
-- 801621133
 ref_16.xxxxxxxx) 
                  and (34 is not NULL)) 
                or ((ref_16.ttt OR
-- 1518597239
 ref_17.student_id2) 
                  or ((1=1))))))
      on (subq_0.c0 = ref_16.student_id4 )
    on (ref_11.ttt OR
-- 1518597239
 nullif(ref_15.student_id2,
          ref_9.student_id3))
where ref_5.xxxxxxxx <>
-- 944614558
 VALUES
-- 358355672
(
    ref_4.ttt)