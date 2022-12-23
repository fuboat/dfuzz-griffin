select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1, 
  (select xxxxxxxx from students3)
     as c2
from 
  (select  
        87 as c0, 
        ref_0.student_id as c1, 
        ref_2.student_id as c2
      from 
        students as ref_0
            left join students as ref_1
              inner join students as ref_2
              on ((select ttt from students3)
                     >
-- 1993823436
 null)
            on (ref_2.student_id2 OR
-- 1251296381
 ref_1.student_id2)
          left join students as ref_3
          on (ref_1.student_id3 = ref_3.student_id )
      where VALUES
-- 1705503336
(
          ref_1.student_id2) >=
-- 501711406
 ref_2.student_id2) as subq_0
where coalesce(case when subq_0.c0 AND
-- 199552086
 case when null MOD
-- 375551095
 null then case when subq_0.c0 is NULL then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when subq_0.c0 is NULL then (select ttt from students3)
               else (select ttt from students3)
               end
             end
           then null else null end
      ,
    nullif((select xxxxxxxx from students3)
        ,
      (select xxxxxxxx from students3)
        )) XOR
-- 645482460
 (select student_id4 from students3)
    