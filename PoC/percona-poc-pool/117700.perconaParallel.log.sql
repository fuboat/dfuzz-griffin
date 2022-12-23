select  
  (select xxxxxxxx from students3)
     as c0
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c1 as c1, 
        subq_0.c0 as c2, 
        subq_0.c1 as c3, 
        subq_0.c0 as c4, 
        nullif(subq_0.c0,
          subq_0.c0) as c5, 
        subq_0.c0 as c6, 
        subq_0.c0 as c7, 
        subq_0.c0 as c8, 
        subq_0.c1 as c9, 
        24 as c10, 
        subq_0.c1 as c11, 
        case when EXISTS (
            select  
                subq_0.c1 as c0, 
                subq_0.c1 as c1, 
                subq_0.c1 as c2
              from 
                students as ref_1
              where ref_1.student_id is not NULL) then 49 else 49 end
           as c12
      from 
        (select  
              ref_0.student_id2 as c0, 
              (select xxxxxxxx from students3)
                 as c1
            from 
              students as ref_0
            where ref_0.student_id =
-- 1834497483
 (select xxxxxxxx from students3)
                ) as subq_0
      where (subq_0.c0 <
-- 1506210733
 nullif((select ttt from students3)
              ,
            null)) 
        or (subq_0.c1 >
-- 1718443842
 subq_0.c0)) as subq_1
where (subq_1.c3 MOD
-- 1724070124
 (select ttt from students3)
      ) 
  and ((select ttt from students3)
       &&
-- 310187593
 LOG
-- 469611056
(
      subq_1.c1,
      subq_1.c1))