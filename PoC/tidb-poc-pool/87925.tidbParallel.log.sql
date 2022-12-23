select  
  subq_1.c2 as c0, 
  subq_1.c5 as c1
from 
  (select  
        ref_3.ttt as c0, 
        ref_1.student_id as c1, 
        ref_0.student_id as c2, 
        ref_1.student_id3 as c3, 
        ref_0.student_id3 as c4, 
        subq_0.c1 as c5, 
        subq_0.c3 as c6, 
        ref_2.student_id as c7
      from 
        students as ref_0
              left join students as ref_1
              on (ref_0.student_id2 is NULL)
            right join students as ref_2
              inner join students3 as ref_3
              on (ref_2.student_id3 >=
-- 904402852
 ref_2.student_id3)
            on (ref_3.xxxxxxxx <>
-- 638055389
 ref_3.xxxxxxxx)
          inner join (select  
                ref_4.student_id2 as c0, 
                ref_4.student_id2 as c1, 
                ref_4.student_id as c2, 
                (select student_id2 from students)
                   as c3
              from 
                students as ref_4
              where (1<>1)) as subq_0
          on (ref_3.xxxxxxxx &&
-- 586946250
 ref_3.ttt)
      where ((1<>1)) 
        or (ref_0.student_id3 /
-- 1311824334
 ref_3.ttt)) as subq_1
where greatest
-- 2004586664
(
    case when subq_1.c4 <
-- 1543291530
 VALUES
-- 507139204
(
          subq_1.c0) then case when (select xxxxxxxx from students3)
             >=
-- 127011757
 null then SHA2
-- 335877162
(
          INTERVAL
-- 613266589
(
            null,
            (select xxxxxxxx from students3)
              ),
          null) else SHA2
-- 335877162
(
          INTERVAL
-- 613266589
(
            null,
            (select xxxxxxxx from students3)
              ),
          null) end
         else case when (select xxxxxxxx from students3)
             >=
-- 127011757
 null then SHA2
-- 335877162
(
          INTERVAL
-- 613266589
(
            null,
            (select xxxxxxxx from students3)
              ),
          null) else SHA2
-- 335877162
(
          INTERVAL
-- 613266589
(
            null,
            (select xxxxxxxx from students3)
              ),
          null) end
         end
      ,
    case when (1=1) then null else null end
      ) <=
-- 1845827372
 subq_1.c0