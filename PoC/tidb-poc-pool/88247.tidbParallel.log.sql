select  
  16 as c0
from 
  (select  
          ref_2.student_id2 as c0, 
          nullif(ref_0.student_id2,
            ref_1.student_id) as c1, 
          ref_2.student_id as c2, 
          ref_0.student_id2 as c3
        from 
          students as ref_0
            inner join students as ref_1
              inner join students as ref_2
              on (ref_1.student_id !=
-- 35005211
 null)
            on (ref_0.student_id is not NULL)
        where (null &
-- 317097467
 (select xxxxxxxx from students3)
              ) 
          or ((((1<>1)) 
              and ((select xxxxxxxx from students3)
                   AND
-- 559301039
 null)) 
            or ((select student_id from students)
                 <
-- 722308542
 ref_0.student_id3))) as subq_0
    right join students as ref_3
    on ((ref_3.student_id2 &&
-- 221558440
 ADDTIME
-- 199411898
(
            (select ttt from students3)
              ,
            null)) 
        and (ref_3.student_id2 *
-- 150122846
 null))
where VALUES
-- 30817357
(
    subq_0.c3) &
-- 1036140795
 subq_0.c1