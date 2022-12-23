select  
  subq_1.c8 as c0, 
  subq_1.c3 as c1, 
  subq_1.c5 as c2, 
  12 as c3, 
  (select student_id4 from students3)
     as c4, 
  subq_1.c3 as c5, 
  (select xxxxxxxx from students3)
     as c6, 
  subq_1.c5 as c7
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c0 as c1, 
        subq_0.c2 as c2, 
        subq_0.c3 as c3, 
        subq_0.c2 as c4, 
        subq_0.c3 as c5, 
        subq_0.c1 as c6, 
        subq_0.c1 as c7, 
        subq_0.c3 as c8, 
        subq_0.c3 as c9, 
        JSON_KEYS
-- 607945771
(
          nullif(null,
            null),
          case when EXISTS (
              select  
                  ref_1.xxxxxxxx as c0, 
                  ref_1.student_id4 as c1, 
                  ref_1.xxxxxxxx as c2, 
                  subq_0.c1 as c3, 
                  ref_1.student_id4 as c4
                from 
                  students3 as ref_1
                where ref_1.ttt is not NULL) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ) as c10
      from 
        (select  
              ref_0.student_id3 as c0, 
              (select xxxxxxxx from students3)
                 as c1, 
              ref_0.student_id3 as c2, 
              ref_0.student_id3 as c3
            from 
              students as ref_0
            where (1=1)) as subq_0
      where case when subq_0.c0 >
-- 1036973552
 null then null else null end
           >
-- 1218707367
 subq_0.c1) as subq_1
where (1<>1)