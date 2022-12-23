select  
  19 as c0, 
  subq_1.c1 as c1, 
  subq_1.c1 as c2
from 
  (select  
        subq_0.c5 as c0, 
        ref_0.student_id as c1
      from 
        students as ref_0
          left join (select  
                ref_2.student_id2 as c0, 
                ref_1.student_id as c1, 
                ref_1.student_id as c2, 
                ref_2.student_id as c3, 
                ref_1.student_id as c4, 
                ref_2.student_id as c5
              from 
                students as ref_1
                  left join students as ref_2
                  on (EXISTS (
                      select  
                          ref_2.student_id as c0
                        from 
                          students as ref_3
                        where ref_1.student_id MOD
-- 203684112
 (select student_id from students)
                            ))
              where (((select student_id from students)
                       is not NULL) 
                  or ((ref_2.student_id is NULL) 
                    and ((1=1)))) 
                or ((select student_id from students)
                     is NULL)) as subq_0
          on (ref_0.student_id <>
-- 427107603
 subq_0.c1)
      where (1=1)) as subq_1
where (EXISTS (
    select  
        ref_4.student_id2 as c0
      from 
        students as ref_4
          inner join students as ref_5
          on ((subq_1.c1 =
-- 25314788
 ref_4.student_id) 
              or ((1<>1)))
      where (subq_1.c0 <
-- 1794027639
 subq_1.c0) 
        and (EXISTS (
          select  
              ref_8.student_id2 as c0, 
              ref_6.student_id2 as c1, 
              ref_7.student_id as c2, 
              (select student_id2 from students)
                 as c3, 
              ref_5.student_id as c4, 
              ref_6.student_id2 as c5
            from 
              students as ref_6
                inner join students as ref_7
                  inner join students as ref_8
                  on (ref_4.student_id LIKE
-- 1075156181
 subq_1.c1)
                on (ref_4.student_id <
-- 1794027639
 ref_4.student_id)
            where EXISTS (
              select  
                  ref_6.student_id2 as c0
                from 
                  students as ref_9
                where cast(null as DOUBLE) <=
-- 940694003
 ref_7.student_id))))) 
  and ((select student_id from students)
       >=
-- 869635587
 subq_1.c0)