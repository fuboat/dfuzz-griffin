select  
  subq_1.c3 as c0, 
  42 as c1, 
  subq_1.c3 as c2, 
  (select student_id from students)
     as c3
from 
  (select  
        (select student_id3 from students)
           as c0, 
        subq_0.c0 as c1, 
        (select student_id3 from students)
           as c2, 
        subq_0.c0 as c3, 
        (select ttt from students3)
           as c4
      from 
        students3 as ref_0
          left join (select  
                ref_1.ttt as c0
              from 
                students3 as ref_1
              where ref_1.student_id4 &&
-- 221558440
 ref_1.ttt) as subq_0
          on (ref_0.ttt = subq_0.c0 )
      where ref_0.xxxxxxxx <
-- 1529195746
 ref_0.student_id4) as subq_1
where (case when subq_1.c2 >
-- 292218004
 subq_1.c4 then INET_NTOA
-- 1460674641
(
        subq_1.c4) else INET_NTOA
-- 1460674641
(
        subq_1.c4) end
       >=
-- 624549797
 subq_1.c0) 
  or (right
-- 1853367538
(
      subq_1.c2,
      case when (subq_1.c4 =
-- 697517721
 subq_1.c2) 
          and ((select xxxxxxxx from students3)
               OR
-- 2137100237
 null) then nullif(null,
          null) else nullif(null,
          null) end
        ) &&
-- 160051528
 nullif((select xxxxxxxx from students3)
        ,
      VALUES
-- 962564682
(
        subq_1.c2)))