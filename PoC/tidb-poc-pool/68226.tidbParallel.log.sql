WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    nullif(subq_0.c0,
      subq_0.c0) as c1
  from 
    (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id as c1
        from 
          students as ref_0
        where ((select xxxxxxxx from students3)
               &&
-- 1703964683
 (select xxxxxxxx from students3)
              ) 
          and (ref_0.student_id is not NULL)) as subq_0
  where (((subq_0.c1 is NULL) 
        and ((select xxxxxxxx from students3)
             LIKE
-- 733053144
 subq_0.c0)) 
      and (nullif((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ) =
-- 1414647625
 concat
-- 1190497565
(
          (select ttt from students3)
            ))) 
    or (nullif(subq_0.c1,
        subq_0.c0) is not NULL))
select  
    case when case when EXISTS (
            select  
                (select ttt from students3)
                   as c0, 
                subq_1.c2 as c1, 
                ref_3.student_id as c2, 
                ref_3.student_id as c3, 
                subq_1.c1 as c4
              from 
                students as ref_3
              where ref_3.student_id3 is NULL) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           >
-- 213801961
 (select xxxxxxxx from students3)
           then subq_1.c2 else subq_1.c2 end
       as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    (select student_id3 from students)
       as c3
  from 
    (select  
          ref_1.ttt as c0, 
          ref_2.student_id4 as c1, 
          ref_1.ttt as c2
        from 
          students3 as ref_1
            right join students3 as ref_2
            on (ref_1.student_id4 OR
-- 1051858969
 ref_2.student_id4)
        where ref_2.xxxxxxxx is NULL) as subq_1
  where VALUES
-- 893920964
(
      subq_1.c0) &
-- 84353895
 subq_1.c0
