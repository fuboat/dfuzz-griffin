select  
  subq_1.c4 as c0
from 
  (select  
        (select student_id from students)
           as c0, 
        subq_0.c0 as c1, 
        74 as c2, 
        case when subq_0.c2 is NULL then 32 else 32 end
           as c3, 
        subq_0.c1 as c4, 
        case when EXISTS (
            select  
                subq_0.c0 as c0, 
                subq_0.c0 as c1
              from 
                students as ref_1
              where ref_1.student_id LIKE
-- 1966545544
 null) then 66 else 66 end
           as c5, 
        subq_0.c2 as c6, 
        subq_0.c0 as c7, 
        subq_0.c1 as c8, 
        subq_0.c0 as c9
      from 
        (select  
              (select student_id from students)
                 as c0, 
              ref_0.student_id2 as c1, 
              ref_0.student_id as c2
            from 
              students as ref_0
            where (1=1)) as subq_0
      where ((subq_0.c0 |
-- 663805363
 null) 
          and (null LIKE
-- 1311533465
 subq_0.c2)) 
        or (subq_0.c1 is NULL)) as subq_1
where (((nullif((select xxxxxxxx from students3)
            ,
          null) /
-- 1978660276
 (select xxxxxxxx from students3)
          ) 
      or (((null XOR
-- 151713439
 null) 
          and (null <
-- 729927118
 subq_1.c8)) 
        or (subq_1.c6 is not NULL))) 
    or (subq_1.c8 is NULL)) 
  or (case when subq_1.c9 /
-- 1519861031
 case when (select ttt from students3)
               XOR
-- 912994403
 subq_1.c1 then (select ttt from students3)
             else (select ttt from students3)
             end
           then null else null end
       OR
-- 512020699
 (select xxxxxxxx from students3)
      )