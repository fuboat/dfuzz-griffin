select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c1 as c5, 
  subq_0.c1 as c6, 
  subq_0.c1 as c7
from 
  (select  
        ref_0.student_id4 as c0, 
        ref_2.xxxxxxxx as c1
      from 
        students3 as ref_0
          left join students3 as ref_1
              left join students3 as ref_2
              on (ref_1.xxxxxxxx = ref_2.xxxxxxxx )
            inner join students3 as ref_3
              right join students3 as ref_4
              on (ref_3.student_id4 = ref_4.student_id4 )
            on (ref_4.ttt <=
-- 1308044878
 ref_3.student_id4)
          on (ref_0.xxxxxxxx !=
-- 336465782
 ref_3.ttt)
      where (ref_2.ttt is NULL) 
        or ((ref_3.student_id4 <>
-- 1953443376
 ref_3.student_id4) 
          and (ref_4.xxxxxxxx is NULL))) as subq_0
where case when subq_0.c1 &&
-- 269455306
 subq_0.c0 then nullif((select ttt from students3)
        ,
      decode
-- 929783631
(
        (select ttt from students3)
          ,
        VALUES
-- 1851329519
(
          subq_0.c1))) else nullif((select ttt from students3)
        ,
      decode
-- 929783631
(
        (select ttt from students3)
          ,
        VALUES
-- 1851329519
(
          subq_0.c1))) end
     <>
-- 2058657199
 null