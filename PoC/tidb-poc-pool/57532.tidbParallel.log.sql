select  
  subq_1.c0 as c0, 
  ref_3.student_id3 as c1
from 
  (select  
          subq_0.c3 as c0
        from 
          (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id2 as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id2 as c3, 
                ref_0.student_id as c4
              from 
                students as ref_0
              where null ^
-- 712633417
 null) as subq_0
        where subq_0.c0 is NULL) as subq_1
    right join students as ref_1
            left join students as ref_2
            on ((select xxxxxxxx from students3)
                   XOR
-- 716334471
 ref_2.student_id)
          inner join students as ref_3
            inner join students3 as ref_4
            on (ref_3.student_id2 LIKE
-- 1144522535
 ref_4.ttt)
          on ((ref_4.ttt <
-- 1909002904
 ref_4.ttt) 
              or (((1=1)) 
                and ((select student_id from students)
                     *
-- 2077486715
 ref_4.ttt)))
        right join (select  
              ref_5.student_id3 as c0, 
              ref_5.student_id2 as c1, 
              ref_5.student_id as c2, 
              ref_5.student_id2 as c3, 
              ref_5.student_id as c4, 
              ref_5.student_id as c5, 
              ref_5.student_id as c6, 
              ref_5.student_id as c7, 
              ref_5.student_id3 as c8, 
              ref_5.student_id3 as c9, 
              88 as c10, 
              ref_5.student_id2 as c11, 
              (select student_id from students)
                 as c12
            from 
              students as ref_5
            where null &
-- 1984210012
 ref_5.student_id2) as subq_2
        on (ref_4.ttt &&
-- 1892066601
 subq_2.c1)
      right join students as ref_6
      on (ref_4.xxxxxxxx MOD
-- 500618996
 ref_4.ttt)
    on (subq_1.c0 = subq_2.c0 )
where atan2
-- 186297783
(
    VALUES
-- 761267672
(
      ref_2.student_id),
    case when (ref_3.student_id3 is NULL) 
        and ((1=1)) then ref_4.ttt else ref_4.ttt end
      ) OR
-- 885799631
 ref_6.student_id