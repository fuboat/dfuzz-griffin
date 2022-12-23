select  
  ref_13.xxxxxxxx as c0, 
  ref_10.student_id2 as c1, 
  coalesce(ref_10.student_id3,
    subq_1.c7) as c2, 
  ref_11.student_id3 as c3
from 
  (select  
            ref_0.student_id4 as c0
          from 
            students3 as ref_0
              inner join students as ref_1
              on (ref_0.xxxxxxxx XOR
-- 1212741422
 ref_0.xxxxxxxx)
          where (ref_0.xxxxxxxx /
-- 181509680
 ref_0.xxxxxxxx) 
            or (ref_1.student_id3 *
-- 1539949164
 ref_0.xxxxxxxx)) as subq_0
      inner join students3 as ref_2
      on (ref_2.xxxxxxxx <=
-- 1543194291
 ref_2.ttt)
    inner join (select  
            ref_6.ttt as c0, 
            ref_7.student_id as c1, 
            ref_3.student_id4 as c2, 
            48 as c3, 
            ref_6.xxxxxxxx as c4, 
            ref_3.xxxxxxxx as c5, 
            ref_7.student_id2 as c6, 
            ref_7.student_id2 as c7, 
            ref_3.student_id4 as c8
          from 
            students3 as ref_3
                inner join students as ref_4
                on (ref_3.student_id4 = ref_4.student_id )
              right join students as ref_5
                  left join students3 as ref_6
                  on (((1<>1)) 
                      or (ref_6.ttt LIKE
-- 215197635
 ref_6.ttt))
                inner join students as ref_7
                on (null ^
-- 1789908814
 (select ttt from students3)
                      )
              on (ref_3.ttt OR
-- 149666284
 (select xxxxxxxx from students3)
                    )
          where EXISTS (
            select  
                ref_4.student_id as c0, 
                ref_3.ttt as c1, 
                ref_6.student_id4 as c2, 
                ref_6.ttt as c3, 
                ref_7.student_id2 as c4, 
                ref_5.student_id3 as c5
              from 
                students3 as ref_8
              where ref_5.student_id2 is NULL)) as subq_1
      inner join students as ref_9
        inner join students as ref_10
            left join students as ref_11
            on ((1=1))
          left join students as ref_12
            right join students3 as ref_13
              right join students as ref_14
              on ((select student_id3 from students)
                     is not NULL)
            on (ref_12.student_id3 = ref_14.student_id )
          on (ref_14.student_id2 /
-- 1025253538
 17)
        on (ref_13.xxxxxxxx !=
-- 614944078
 ref_13.ttt)
      on (ref_13.ttt !=
-- 825947892
 ref_13.ttt)
    on ((subq_1.c4 |
-- 812731291
 VALUES
-- 1466124463
(
            ref_2.ttt)) 
        and ((1=1)))
where null &
-- 438300206
 subq_1.c4