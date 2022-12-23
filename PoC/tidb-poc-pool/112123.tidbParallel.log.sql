select  
  subq_0.c2 as c0, 
  subq_0.c3 as c1, 
  ref_12.student_id2 as c2
from 
  students as ref_0
              right join students3 as ref_1
              on (ref_0.student_id3 = ref_1.student_id4 )
            inner join students3 as ref_2
              right join students3 as ref_3
                inner join students as ref_4
                on (ref_4.student_id3 LIKE
-- 719824015
 ref_3.student_id4)
              on (ref_2.xxxxxxxx = ref_3.xxxxxxxx )
            on ((1<>1))
          left join students3 as ref_5
          on (ref_5.ttt is not NULL)
        right join students3 as ref_6
        on (ref_1.ttt LIKE
-- 2012422292
 ref_4.student_id3)
      right join students as ref_7
          inner join students as ref_8
          on (ref_7.student_id3 = ref_8.student_id )
        left join (select  
                ref_9.student_id2 as c0, 
                ref_9.student_id as c1, 
                ref_9.student_id2 as c2, 
                ref_9.student_id as c3
              from 
                students as ref_9
              where (1<>1)) as subq_0
          right join students as ref_10
            inner join students as ref_11
              right join students as ref_12
              on ((null &&
-- 562824495
 null) 
                  and (EXISTS (
                    select  
                        ref_13.student_id3 as c0, 
                        ref_13.student_id as c1, 
                        ref_12.student_id as c2, 
                        ref_11.student_id as c3
                      from 
                        students as ref_13
                      where null XOR
-- 1004012459
 ref_13.student_id3)))
            on ((select ttt from students3)
                   AND
-- 1987563924
 ref_11.student_id3)
          on (subq_0.c0 is NULL)
        on ((ref_7.student_id ^
-- 1670325922
 null) 
            or (((subq_0.c0 is not NULL) 
                or (ref_10.student_id3 is not NULL)) 
              and (subq_0.c2 OR
-- 1203465657
 ref_11.student_id3)))
      on (((ref_0.student_id2 is not NULL) 
            and (ref_3.student_id4 is NULL)) 
          or (ref_8.student_id3 !=
-- 498900178
 ref_3.xxxxxxxx))
    inner join students3 as ref_14
      right join (select  
            ref_15.student_id2 as c0, 
            ref_15.student_id as c1, 
            ref_15.student_id2 as c2
          from 
            students as ref_15
          where ref_15.student_id2 <=
-- 2141416429
 null) as subq_1
      on (((select student_id from students)
               |
-- 68822516
 subq_1.c2) 
          or (null &
-- 1077829877
 ref_14.xxxxxxxx))
    on (ref_3.ttt ||
-- 631794669
 ref_3.ttt)
where ref_14.xxxxxxxx !=
-- 522665740
 VALUES
-- 1694978850
(
    subq_1.c2)