select  
  subq_1.c0 as c0, 
  94 as c1, 
  subq_1.c0 as c2, 
  subq_1.c1 as c3, 
  subq_1.c2 as c4, 
  (select student_id3 from students)
     as c5
from 
  (select  
        subq_0.c5 as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2
      from 
        (select  
              ref_1.student_id3 as c0, 
              39 as c1, 
              7 as c2, 
              ref_1.student_id3 as c3, 
              ref_0.student_id4 as c4, 
              ref_0.ttt as c5
            from 
              students3 as ref_0
                inner join students as ref_1
                  left join students as ref_2
                  on (EXISTS (
                      select  
                          ref_3.student_id3 as c0, 
                          ref_2.student_id2 as c1, 
                          ref_1.student_id2 as c2, 
                          ref_2.student_id2 as c3, 
                          ref_3.student_id as c4
                        from 
                          students as ref_3
                        where (1<>1)))
                on (ref_2.student_id2 OR
-- 1537387453
 ref_0.ttt)
            where ref_1.student_id3 ||
-- 1070058320
 ref_0.xxxxxxxx) as subq_0
      where subq_0.c5 ^
-- 232970514
 subq_0.c0) as subq_1
where ((select student_id from students)
       MOD
-- 1777080124
 concat_ws
-- 300545117
(
      VALUES
-- 1741152161
(
        subq_1.c1),
      (select student_id4 from students3)
        )) 
  or (subq_1.c0 !=
-- 910045329
 subq_1.c2)