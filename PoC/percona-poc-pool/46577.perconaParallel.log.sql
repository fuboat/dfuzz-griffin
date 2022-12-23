select  
  (select student_id4 from students3)
     as c0
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c2 as c1, 
        subq_0.c2 as c2, 
        45 as c3, 
        case when ((select xxxxxxxx from students3)
                 <=
-- 1044229754
 8) 
            or (EXISTS (
              select  
                  ref_1.student_id3 as c0, 
                  subq_0.c0 as c1
                from 
                  students as ref_1
                where (((1<>1)) 
                    or ((60 is not NULL) 
                      and (null MOD
-- 86307792
 ref_1.student_id2))) 
                  and (88 is NULL))) then 53 else 53 end
           as c4
      from 
        (select  
              (select student_id from students)
                 as c0, 
              ref_0.student_id as c1, 
              81 as c2, 
              ref_0.student_id2 as c3
            from 
              students as ref_0
            where (ref_0.student_id2 is NULL) 
              and (null >
-- 1267096394
 2)) as subq_0
      where null >
-- 1267096394
 case when (select xxxxxxxx from students3)
               *
-- 1726094397
 (select ttt from students3)
               then subq_0.c0 else subq_0.c0 end
          ) as subq_1
where JSON_QUOTE
-- 128244379
(
    case when (select xxxxxxxx from students3)
           OR
-- 2041153491
 subq_1.c1 then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ) &
-- 505626056
 (select xxxxxxxx from students3)
    