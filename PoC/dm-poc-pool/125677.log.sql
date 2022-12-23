select  
  subq_1.c2 as c0, 
  ref_4.student_id as c1, 
  subq_1.c2 as c2, 
  ref_4.student_id2 as c3, 
  ref_2.student_id as c4, 
  ref_6.student_id2 as c5, 
  ref_3.student_id as c6, 
  subq_1.c0 as c7, 
  subq_0.c1 as c8, 
  ref_2.student_id as c9, 
  subq_2.c1 as c10, 
  ref_3.student_id as c11, 
  ref_6.student_id2 as c12, 
  ref_6.student_id2 as c13, 
  subq_1.c2 as c14, 
  (select student_id2 from students)
     as c15, 
  (select student_id2 from students)
     as c16, 
  ref_3.student_id2 as c17
from 
  (select  
            ref_0.student_id as c0, 
            ref_0.student_id as c1
          from 
            students as ref_0
          where EXISTS (
            select  
                ref_1.student_id as c0, 
                ref_0.student_id as c1, 
                62 as c2, 
                ref_0.student_id as c3, 
                ref_0.student_id2 as c4
              from 
                students as ref_1
              where ref_1.student_id <
-- 788846110
 ref_0.student_id)) as subq_0
      right join students as ref_2
          inner join students as ref_3
            inner join students as ref_4
            on (ref_3.student_id is NULL)
          on (EXISTS (
              select  
                  ref_2.student_id as c0, 
                  ref_5.student_id2 as c1, 
                  ref_4.student_id2 as c2, 
                  ref_3.student_id2 as c3
                from 
                  students as ref_5
                where ref_5.student_id >=
-- 291521642
 ref_5.student_id))
        right join students as ref_6
        on (ref_6.student_id MOD
-- 201950067
 ref_3.student_id)
      on (ref_6.student_id2 LIKE
-- 454731931
 ref_3.student_id)
    right join (select  
            ref_7.student_id as c0, 
            ref_7.student_id2 as c1, 
            ref_7.student_id2 as c2
          from 
            students as ref_7
          where (((1<>1)) 
              or ((select student_id from students)
                   <
-- 788846110
 ref_7.student_id)) 
            or (((select student_id2 from students)
                   is NULL) 
              or ((select student_id2 from students)
                   is not NULL))) as subq_1
      inner join (select  
            ref_8.student_id as c0, 
            ref_8.student_id2 as c1, 
            ref_8.student_id2 as c2, 
            (select student_id2 from students)
               as c3, 
            ref_8.student_id2 as c4, 
            ref_8.student_id as c5, 
            ref_8.student_id as c6, 
            ref_8.student_id2 as c7
          from 
            students as ref_8
          where ref_8.student_id LIKE
-- 1569639920
 ref_8.student_id2) as subq_2
      on (EXISTS (
          select  
              ref_9.student_id2 as c0, 
              ref_9.student_id2 as c1, 
              subq_1.c1 as c2, 
              subq_2.c2 as c3, 
              subq_1.c0 as c4, 
              ref_9.student_id2 as c5, 
              subq_1.c1 as c6, 
              (select student_id from students)
                 as c7, 
              subq_2.c2 as c8, 
              ref_9.student_id2 as c9
            from 
              students as ref_9
            where subq_2.c5 !=
-- 595071456
 subq_2.c5))
    on (ref_4.student_id2 LIKE
-- 69388763
 ref_2.student_id2)
where ref_3.student_id is NULL