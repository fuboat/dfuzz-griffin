select  
  case when subq_1.c0 is NULL then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     as c0, 
  atan2
-- 1225382524
(
    (select ttt from students3)
      ,
    coalesce(null,
      TO_BASE64
-- 345967621
(
        JSON_LENGTH
-- 754496780
(
          null)))) as c1, 
  ref_0.student_id3 as c2
from 
  students as ref_0
    right join (select  
          subq_0.c3 as c0, 
          subq_0.c0 as c1, 
          subq_0.c1 as c2, 
          subq_0.c4 as c3
        from 
          (select  
                ref_1.student_id3 as c0, 
                ref_1.student_id3 as c1, 
                ref_2.student_id2 as c2, 
                ref_1.student_id2 as c3, 
                ref_2.student_id as c4, 
                ref_1.student_id as c5, 
                ref_1.student_id3 as c6, 
                ref_1.student_id as c7
              from 
                students as ref_1
                  left join students as ref_2
                  on (null <>
-- 1221216242
 ref_1.student_id3)
              where (null *
-- 1589221326
 ref_2.student_id3) 
                or (((1=1)) 
                  or (ref_1.student_id2 LIKE
-- 1067604223
 (select student_id from students)
                      ))) as subq_0
        where (1=1)) as subq_1
    on (ref_0.student_id2 = subq_1.c0 )
where (JSON_LENGTH
-- 1417551820
(
      VALUES
-- 1499833713
(
        ref_0.student_id),
      (select ttt from students3)
        ) MOD
-- 1392042210
 null) 
  or (ref_0.student_id2 is not NULL)