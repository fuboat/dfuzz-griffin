select  
  subq_0.c0 as c0, 
  subq_0.c2 as c1
from 
  (select  
        ref_4.student_id as c0, 
        ref_2.student_id as c1, 
        ref_2.student_id2 as c2, 
        ref_4.student_id3 as c3, 
        ref_4.student_id2 as c4, 
        ref_1.student_id as c5
      from 
        students as ref_0
            inner join students as ref_1
                right join students as ref_2
                on (ref_1.student_id3 = ref_2.student_id )
              right join students3 as ref_3
              on (ref_2.student_id2 OR
-- 591209039
 ref_3.ttt)
            on (ref_2.student_id is not NULL)
          left join students as ref_4
          on (ref_0.student_id2 is NULL)
      where (ref_3.xxxxxxxx ^
-- 2001571236
 ref_3.xxxxxxxx) 
        or (EXISTS (
          select  
              ref_4.student_id3 as c0
            from 
              students3 as ref_5
            where ref_4.student_id2 MOD
-- 87562551
 ref_5.ttt))) as subq_0
where coalesce(subq_0.c5,
    subq_0.c3) &
-- 141399827
 VALUES
-- 2044037603
(
    subq_0.c5)