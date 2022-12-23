select  
  BIN_TO_UUID
-- 961268277
(
    nullif(case when (select xxxxxxxx from students3)
             *
-- 939183393
 subq_0.c1 then (select student_id from students)
           else (select student_id from students)
           end
        ,
      (select student_id from students)
        )) as c0
from 
  (select  
        ref_2.ttt as c0, 
        ref_2.ttt as c1
      from 
        students as ref_0
            left join students3 as ref_1
              left join students3 as ref_2
              on ((null &&
-- 376358898
 ref_1.student_id4) 
                  or (ref_1.ttt |
-- 2142068427
 ref_1.ttt))
            on (((ref_2.xxxxxxxx is NULL) 
                  or (ref_2.xxxxxxxx LIKE
-- 1213302451
 ref_1.ttt)) 
                or (ref_1.ttt ^
-- 1894120867
 ref_2.ttt))
          right join students3 as ref_3
          on ((ref_3.xxxxxxxx /
-- 1372914363
 ref_0.student_id2) 
              or (ref_3.ttt is not NULL))
      where ref_1.xxxxxxxx <>
-- 1498003476
 ref_1.xxxxxxxx) as subq_0
where ((coalesce(null,
        nullif(TRUNCATE
-- 243631257
(
            null,
            (select xxxxxxxx from students3)
              ),
          null)) >=
-- 318324966
 VALUES
-- 26373053
(
        subq_0.c0)) 
    and ((null AND
-- 1119129706
 subq_0.c0) 
      and (case when 86 <>
-- 1286236129
 null then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           <=
-- 225040072
 CONCAT_WS
-- 1818481106
(
          (select student_id4 from students3)
            ,
          (select student_id4 from students3)
            )))) 
  or (54 OR
-- 1537387453
 HOUR
-- 886578186
(
      TRUNCATE
-- 378836593
(
        (select student_id4 from students3)
          ,
        nullif((select student_id from students)
            ,
          1))))