select  
  subq_0.c1 as c0, 
  22 as c1, 
  subq_0.c1 as c2
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_2.xxxxxxxx as c1
      from 
        students as ref_0
            right join students3 as ref_1
            on (ref_0.student_id3 = ref_1.student_id4 )
          left join students3 as ref_2
          on (ref_1.student_id4 is not NULL)
      where (case when ref_1.xxxxxxxx =
-- 2006811972
 ref_2.xxxxxxxx then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
             >=
-- 364319529
 ref_1.xxxxxxxx) 
        or (ref_1.xxxxxxxx &&
-- 327254586
 ref_2.student_id4)) as subq_0
where case when nullif((select ttt from students3)
          ,
        VALUES
-- 336428585
(
          subq_0.c0)) OR
-- 1630634994
 nullif(null,
        (select ttt from students3)
          ) then INET6_ATON
-- 1921376925
(
      subq_0.c0) else INET6_ATON
-- 1921376925
(
      subq_0.c0) end
     |
-- 371653516
 subq_0.c0