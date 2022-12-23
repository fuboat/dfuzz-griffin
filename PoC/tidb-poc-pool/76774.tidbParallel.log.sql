select  
  ref_8.student_id as c0, 
  ref_7.ttt as c1, 
  ref_8.student_id3 as c2, 
  ref_8.student_id2 as c3, 
  ref_7.ttt as c4, 
  COALESCE
-- 836802671
(
    ref_7.student_id4) as c5
from 
  (select  
          ref_2.student_id2 as c0
        from 
          students3 as ref_0
              inner join students as ref_1
              on (ref_0.ttt >=
-- 2118421993
 ref_0.xxxxxxxx)
            right join students as ref_2
            on (ref_1.student_id OR
-- 1707056552
 ref_0.xxxxxxxx)
        where ref_0.xxxxxxxx OR
-- 1874799051
 71) as subq_0
    right join (select  
            ref_5.student_id2 as c0, 
            ref_3.student_id as c1, 
            ref_5.student_id as c2, 
            55 as c3, 
            ref_3.student_id as c4, 
            ref_3.student_id2 as c5, 
            ref_5.student_id2 as c6, 
            ref_3.student_id3 as c7, 
            ref_3.student_id as c8, 
            ref_4.xxxxxxxx as c9, 
            ref_3.student_id as c10, 
            ref_4.ttt as c11
          from 
            students as ref_3
              inner join students3 as ref_4
                inner join students as ref_5
                on (ref_4.student_id4 = ref_5.student_id )
              on (ref_3.student_id2 = ref_5.student_id )
          where EXISTS (
            select  
                ref_4.ttt as c0
              from 
                students3 as ref_6
              where ((ref_4.xxxxxxxx MOD
-- 1780172261
 ref_6.ttt) 
                  and (ref_5.student_id3 is not NULL)) 
                or (ref_3.student_id3 /
-- 1139901474
 ref_5.student_id))) as subq_1
      left join students3 as ref_7
          right join students as ref_8
          on (ref_8.student_id3 LIKE
-- 1395132002
 ref_8.student_id)
        left join students as ref_9
        on (ref_8.student_id3 = ref_9.student_id )
      on (subq_1.c9 &&
-- 791698927
 (select student_id4 from students3)
            )
    on ((select ttt from students3)
           &&
-- 1687926652
 ref_7.xxxxxxxx)
where ref_9.student_id <=
-- 434248626
 VALUES
-- 1028676782
(
    ref_7.xxxxxxxx)