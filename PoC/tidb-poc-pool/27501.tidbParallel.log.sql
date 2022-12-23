select  
  subq_0.c4 as c0
from 
  (select  
        upper
-- 835294594
(
          ref_1.xxxxxxxx) as c0, 
        ref_2.xxxxxxxx as c1, 
        ref_0.student_id4 as c2, 
        ref_3.student_id4 as c3, 
        ref_2.xxxxxxxx as c4
      from 
        students3 as ref_0
            right join students3 as ref_1
              inner join students3 as ref_2
              on (ref_2.ttt <
-- 932722709
 ref_2.student_id4)
            on (ref_1.student_id4 is not NULL)
          inner join students3 as ref_3
          on ((ref_0.ttt >=
-- 814538696
 ref_2.ttt) 
              or (ref_0.xxxxxxxx is NULL))
      where ref_1.student_id4 >
-- 291433477
 case when ref_2.student_id4 >=
-- 777902837
 ref_3.xxxxxxxx then ref_3.student_id4 else ref_3.student_id4 end
          ) as subq_0
where (case when (subq_0.c3 /
-- 1371866799
 null) 
        and (subq_0.c2 =
-- 434961248
 subq_0.c2) then ADDTIME
-- 2128411393
(
        subq_0.c2,
        SECOND
-- 654489473
(
          subq_0.c4)) else ADDTIME
-- 2128411393
(
        subq_0.c2,
        SECOND
-- 654489473
(
          subq_0.c4)) end
       ^
-- 1145851531
 subq_0.c4) 
  or (VALUES
-- 1886996773
(
      subq_0.c3) <>
-- 5767280
 subq_0.c3)