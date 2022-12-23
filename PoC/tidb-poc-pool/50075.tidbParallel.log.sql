select  
  subq_0.c0 as c0, 
  ref_5.student_id as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  AES_DECRYPT
-- 2022576525
(
    null,
    null) as c6, 
  ref_5.student_id2 as c7, 
  ref_5.student_id2 as c8, 
  ref_5.student_id3 as c9, 
  subq_0.c0 as c10, 
  subq_0.c0 as c11
from 
  (select  
          ref_0.student_id2 as c0
        from 
          students as ref_0
              inner join students as ref_1
              on (ref_1.student_id2 is not NULL)
            left join students3 as ref_2
            on (ref_0.student_id2 &
-- 1894638889
 ref_1.student_id2)
        where EXISTS (
          select  
              ref_3.student_id4 as c0, 
              ref_0.student_id3 as c1, 
              ref_3.xxxxxxxx as c2, 
              ref_0.student_id2 as c3
            from 
              students3 as ref_3
            where EXISTS (
              select  
                  ref_2.xxxxxxxx as c0, 
                  1 as c1, 
                  ref_4.ttt as c2, 
                  ref_4.ttt as c3, 
                  ref_1.student_id2 as c4, 
                  ref_2.xxxxxxxx as c5, 
                  ref_3.xxxxxxxx as c6, 
                  ref_1.student_id as c7, 
                  ref_2.student_id4 as c8, 
                  (select student_id2 from students)
                     as c9, 
                  ref_1.student_id as c10, 
                  ref_1.student_id as c11, 
                  ref_4.ttt as c12
                from 
                  students3 as ref_4
                where ref_1.student_id |
-- 2082204601
 ref_0.student_id3))) as subq_0
    left join students as ref_5
    on ((select xxxxxxxx from students3)
           &
-- 41429801
 subq_0.c0)
where ref_5.student_id2 /
-- 385847495
 VALUES
-- 1648790868
(
    ref_5.student_id)