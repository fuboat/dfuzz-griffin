select  
  subq_1.c2 as c0, 
  subq_2.c3 as c1, 
  subq_1.c2 as c2
from 
  (select  
            ref_0.ttt as c0, 
            ref_0.xxxxxxxx as c1
          from 
            students3 as ref_0
          where (1=1)) as subq_0
      right join (select  
            ref_1.student_id as c0, 
            ref_1.student_id3 as c1, 
            ref_1.student_id2 as c2, 
            92 as c3
          from 
            students as ref_1
          where EXISTS (
            select  
                ref_1.student_id2 as c0, 
                ref_1.student_id3 as c1, 
                ref_1.student_id3 as c2, 
                ref_2.student_id2 as c3, 
                ref_2.student_id2 as c4, 
                ref_1.student_id as c5, 
                ref_2.student_id2 as c6, 
                ref_2.student_id3 as c7, 
                ref_2.student_id as c8, 
                ref_2.student_id3 as c9, 
                ref_1.student_id as c10, 
                ref_2.student_id3 as c11, 
                59 as c12, 
                ref_2.student_id3 as c13, 
                ref_1.student_id as c14
              from 
                students as ref_2
              where ref_2.student_id3 *
-- 168002245
 (select ttt from students3)
                  )) as subq_1
      on ((subq_0.c0 >=
-- 950390868
 subq_1.c2) 
          and (subq_1.c1 !=
-- 1365180540
 subq_1.c3))
    inner join (select  
          ref_3.ttt as c0, 
          ref_5.xxxxxxxx as c1, 
          ref_3.xxxxxxxx as c2, 
          coalesce(ref_3.ttt,
            ref_3.ttt) as c3, 
          ref_4.student_id3 as c4
        from 
          students3 as ref_3
            inner join students as ref_4
              inner join students3 as ref_5
              on (ref_5.ttt /
-- 971899228
 ref_4.student_id2)
            on (ref_5.student_id4 is not NULL)
        where (select student_id from students)
             XOR
-- 1001089438
 ref_4.student_id3) as subq_2
    on ((1<>1))
where (subq_2.c0 *
-- 1631518149
 subq_0.c1) 
  or (VALUES
-- 1517358825
(
      subq_0.c1) MOD
-- 1989806367
 subq_2.c1)