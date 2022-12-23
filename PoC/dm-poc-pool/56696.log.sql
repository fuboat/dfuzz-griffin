select  
  ref_0.student_id2 as c0, 
  ref_0.student_id2 as c1, 
  subq_0.c1 as c2, 
  subq_0.c1 as c3, 
  ref_0.student_id2 as c4, 
  subq_0.c1 as c5, 
  ref_0.student_id2 as c6, 
  ref_0.student_id as c7, 
  subq_0.c1 as c8, 
  subq_0.c1 as c9, 
  subq_0.c0 as c10, 
  UPPER
-- 694926770
(
    cast(ref_0.student_id2 as TEXT)) as c11, 
  ref_0.student_id2 as c12, 
  subq_0.c0 as c13, 
  ref_0.student_id2 as c14, 
  ref_0.student_id2 as c15, 
  ref_0.student_id2 as c16, 
  ref_0.student_id2 as c17, 
  subq_0.c1 as c18
from 
  students as ref_0
    inner join (select  
          ref_1.student_id as c0, 
          ref_1.student_id as c1
        from 
          students as ref_1
        where ((select student_id2 from students)
               is NULL) 
          or ((ref_1.student_id =
-- 1351060161
 ref_1.student_id) 
            and (((EXISTS (
                  select  
                      ref_1.student_id2 as c0, 
                      ref_1.student_id as c1, 
                      ref_1.student_id2 as c2, 
                      ref_1.student_id as c3
                    from 
                      students as ref_2
                    where EXISTS (
                      select  
                          ref_1.student_id2 as c0, 
                          ref_2.student_id as c1, 
                          ref_2.student_id2 as c2
                        from 
                          students as ref_3
                        where ((1<>1)) 
                          and ((1<>1))))) 
                or ((select student_id from students)
                     <=
-- 844608174
 ref_1.student_id)) 
              or ((select student_id2 from students)
                   is not NULL)))) as subq_0
    on (ref_0.student_id <
-- 267145024
 subq_0.c0)
where ((subq_0.c0 LIKE
-- 6507047
 ref_0.student_id2) 
    and (subq_0.c0 !=
-- 203488673
 ref_0.student_id)) 
  and (ref_0.student_id =
-- 1351060161
 subq_0.c1)