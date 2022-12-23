WITH 
jennifer_0 AS (select  
    subq_1.c1 as c0
  from 
    (select  
          subq_0.c3 as c0, 
          subq_0.c1 as c1, 
          subq_0.c5 as c2, 
          subq_0.c5 as c3
        from 
          (select  
                90 as c0, 
                (select student_id2 from students)
                   as c1, 
                (select student_id from students)
                   as c2, 
                ref_0.student_id2 as c3, 
                ref_0.student_id as c4, 
                ref_0.student_id as c5
              from 
                students as ref_0
              where ref_0.student_id2 LIKE
-- 752138887
 ref_0.student_id) as subq_0
        where subq_0.c5 =
-- 1843513546
 subq_0.c4) as subq_1
  where cast(nullif((select student_id from students)
        ,
      subq_1.c2) as DOUBLE) is NULL)
select  
    case when (ref_2.c0 LIKE
-- 320610556
 ref_1.student_id2) 
        or (cast(null as DOUBLE) !=
-- 1252278825
 ref_3.student_id) then ref_1.student_id else ref_1.student_id end
       as c0
  from 
    students as ref_1
        inner join jennifer_0 as ref_2
        on (ref_1.student_id !=
-- 1252278825
 ref_1.student_id)
      left join students as ref_3
      on ((ref_3.student_id is not NULL) 
          or ((ref_3.student_id LIKE
-- 1930703970
 ref_3.student_id2) 
            and (ref_1.student_id !=
-- 1252278825
 ref_3.student_id)))
  where (((select student_id from students)
           is NULL) 
      or ((select student_id from students)
           is not NULL)) 
    or (ref_1.student_id is NULL)
