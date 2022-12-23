WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          ref_0.student_id as c0, 
          case when (EXISTS (
                select  
                    ref_0.student_id as c0, 
                    ref_1.student_id2 as c1, 
                    ref_0.student_id as c2, 
                    ref_0.student_id as c3, 
                    ref_0.student_id2 as c4, 
                    ref_1.student_id2 as c5
                  from 
                    students as ref_1
                  where ref_0.student_id LIKE
-- 269436105
 ref_0.student_id)) 
              and (ref_0.student_id ==
-- 1888325480
 ref_0.student_id) then (select student_id from students)
               else (select student_id from students)
               end
             as c1
        from 
          students as ref_0
        where ref_0.student_id >=
-- 889728184
 ref_0.student_id) as subq_0
  where subq_0.c1 !=
-- 1939880258
 subq_0.c1)
select  
    subq_1.c0 as c0, 
    ref_3.c0 as c1, 
    57 as c2, 
    subq_1.c2 as c3
  from 
    (select  
            ref_2.c0 as c0, 
            ref_2.c0 as c1, 
            ref_2.c0 as c2
          from 
            jennifer_0 as ref_2
          where ref_2.c0 <=
-- 654443493
 ref_2.c0) as subq_1
      inner join jennifer_0 as ref_3
      on ((1<>1))
  where (1<>1)
