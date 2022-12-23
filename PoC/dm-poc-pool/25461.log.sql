WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c1 as c2, 
    subq_0.c1 as c3
  from 
    (select  
          case when EXISTS (
              select  
                  ref_2.student_id as c0
                from 
                  students as ref_2
                where (ref_0.student_id2 LIKE
-- 2111866225
 ref_0.student_id2) 
                  and (ref_1.student_id !=
-- 652055793
 ref_1.student_id)) then ref_0.student_id else ref_0.student_id end
             as c0, 
          ref_1.student_id2 as c1
        from 
          students as ref_0
            inner join students as ref_1
            on (ref_1.student_id >
-- 1368676368
 ref_0.student_id)
        where (select student_id from students)
             !=
-- 652055793
 ref_1.student_id) as subq_0
  where ((1<>1)) 
    or (subq_0.c0 >
-- 1368676368
 subq_0.c0))
select  
    subq_1.c4 as c0
  from 
    (select  
            ref_3.student_id as c0, 
            ref_3.student_id as c1, 
            ref_3.student_id2 as c2, 
            ref_3.student_id as c3, 
            ref_3.student_id2 as c4
          from 
            students as ref_3
          where ref_3.student_id LIKE
-- 252818718
 cast(null as TEXT)) as subq_1
      left join students as ref_4
      on (EXISTS (
          select  
              ref_5.c2 as c0, 
              ref_4.student_id as c1, 
              ref_5.c2 as c2, 
              subq_1.c0 as c3, 
              subq_1.c1 as c4
            from 
              jennifer_0 as ref_5
            where subq_1.c1 >
-- 1368676368
 ref_5.c0))
  where 74 is not NULL
