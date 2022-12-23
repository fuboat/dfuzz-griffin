select  
  ref_0.xxxxxxxx as c0
from 
  students3 as ref_0
    right join (select  
          ref_5.ttt as c0, 
          ref_1.student_id3 as c1, 
          ref_5.student_id4 as c2, 
          ref_5.xxxxxxxx as c3, 
          ref_4.xxxxxxxx as c4, 
          ref_5.xxxxxxxx as c5, 
          JSON_KEYS
-- 1045069410
(
            ref_2.student_id2,
            ref_3.student_id) as c6, 
          ref_5.xxxxxxxx as c7, 
          ref_1.student_id3 as c8
        from 
          students as ref_1
                  inner join students as ref_2
                  on ((ref_2.student_id2 is NULL) 
                      and ((select student_id from students)
                           &&
-- 1610120709
 null))
                inner join students as ref_3
                on (ref_2.student_id3 is NULL)
              right join students3 as ref_4
              on (ref_4.ttt *
-- 200747796
 (select xxxxxxxx from students3)
                    )
            inner join students3 as ref_5
            on (((select ttt from students3)
                     <>
-- 1967681095
 ref_4.xxxxxxxx) 
                and (ref_3.student_id =
-- 555996658
 ref_1.student_id3))
        where ref_2.student_id3 LIKE
-- 1472576335
 ref_5.ttt) as subq_0
    on ((ref_0.xxxxxxxx is NULL) 
        or (ref_0.xxxxxxxx is NULL))
where (VALUES
-- 962564682
(
      ref_0.ttt) is NULL) 
  or ((subq_0.c8 OR
-- 887077888
 ref_0.xxxxxxxx) 
    and (subq_0.c1 LIKE
-- 1219407971
 subq_0.c2))