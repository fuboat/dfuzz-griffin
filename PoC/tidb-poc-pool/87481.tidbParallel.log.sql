select  
  subq_0.c0 as c0, 
  65 as c1, 
  88 as c2, 
  ref_12.student_id4 as c3, 
  ref_13.student_id as c4
from 
  students3 as ref_0
        inner join students3 as ref_1
          left join (select  
                ref_2.student_id2 as c0, 
                82 as c1, 
                ref_2.student_id3 as c2, 
                ref_2.student_id2 as c3, 
                (select student_id from students)
                   as c4, 
                ref_2.student_id2 as c5, 
                ref_2.student_id3 as c6, 
                ref_2.student_id as c7, 
                ref_2.student_id as c8, 
                ref_2.student_id2 as c9, 
                ref_2.student_id as c10, 
                ref_2.student_id as c11, 
                ref_2.student_id2 as c12
              from 
                students as ref_2
              where EXISTS (
                select  
                    ref_2.student_id3 as c0
                  from 
                    students as ref_3
                  where ref_3.student_id2 is not NULL)) as subq_0
          on (subq_0.c2 OR
-- 1817367798
 ref_1.ttt)
        on (ref_1.xxxxxxxx <=
-- 5818569
 subq_0.c2)
      left join students3 as ref_4
      on (ref_0.student_id4 |
-- 898581402
 (select student_id from students)
            )
    left join students3 as ref_5
        inner join (select  
                ref_6.xxxxxxxx as c0, 
                ref_6.xxxxxxxx as c1, 
                ref_6.ttt as c2, 
                ref_6.student_id4 as c3, 
                ref_6.xxxxxxxx as c4, 
                ref_6.xxxxxxxx as c5, 
                ref_6.xxxxxxxx as c6, 
                ref_6.xxxxxxxx as c7, 
                ref_6.ttt as c8, 
                ref_6.ttt as c9, 
                ref_6.student_id4 as c10, 
                ref_6.student_id4 as c11, 
                ref_6.student_id4 as c12
              from 
                students3 as ref_6
              where ref_6.student_id4 ^
-- 23698779
 ref_6.student_id4) as subq_1
          right join students3 as ref_7
              right join students3 as ref_8
                  inner join students as ref_9
                  on (ref_8.ttt /
-- 823837557
 ref_8.ttt)
                left join students as ref_10
                on (ref_9.student_id3 <>
-- 1245041636
 ref_9.student_id3)
              on (ref_8.ttt !=
-- 1770016228
 ref_8.xxxxxxxx)
            left join students as ref_11
              inner join students3 as ref_12
              on (null MOD
-- 263281188
 ref_12.xxxxxxxx)
            on (ref_8.ttt <
-- 966482116
 ref_11.student_id3)
          on (subq_1.c11 = ref_8.student_id4 )
        on (subq_1.c1 is NULL)
      right join students as ref_13
      on (ref_10.student_id2 = ref_13.student_id )
    on ((1=1))
where (ref_9.student_id >
-- 445173738
 ref_7.ttt) 
  or (ref_13.student_id2 <>
-- 1245041636
 VALUES
-- 1543216584
(
      ref_0.student_id4))