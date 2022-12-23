select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1, 
  subq_0.c2 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c1 as c5, 
  subq_0.c2 as c6, 
  subq_0.c2 as c7
from 
  (select  
        45 as c0, 
        ref_1.student_id3 as c1, 
        (select xxxxxxxx from students3)
           as c2
      from 
        students as ref_0
          left join students as ref_1
          on (EXISTS (
              select  
                  ref_1.student_id3 as c0, 
                  ref_2.ttt as c1, 
                  ref_2.ttt as c2
                from 
                  students3 as ref_2
                where ((ref_2.ttt |
-- 606199759
 ref_2.xxxxxxxx) 
                    and (((1=1)) 
                      and (ref_2.xxxxxxxx MOD
-- 1857756970
 ref_2.xxxxxxxx))) 
                  and (ref_2.xxxxxxxx <=
-- 404158660
 ref_2.xxxxxxxx)))
      where power
-- 1433815305
(
          null,
          JSON_LENGTH
-- 68728258
(
            null,
            null)) !=
-- 596516649
 (select xxxxxxxx from students3)
          ) as subq_0
where (subq_0.c2 is NULL) 
  or (subq_0.c1 |
-- 378469911
 nullif((select ttt from students3)
        ,
      VALUES
-- 925357509
(
        subq_0.c0)))