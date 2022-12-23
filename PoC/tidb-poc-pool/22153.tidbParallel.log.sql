select  
  (select student_id2 from students)
     as c0, 
  least
-- 1748114096
(
    (select ttt from students3)
      ,
    subq_1.c0) as c1, 
  subq_0.c1 as c2, 
  nullif(subq_0.c1,
    subq_0.c1) as c3, 
  subq_0.c0 as c4, 
  96 as c5, 
  STR_TO_DATE
-- 373328854
(
    nullif(subq_0.c0,
      coalesce(subq_0.c0,
        subq_0.c0)),
    subq_0.c1) as c6, 
  subq_1.c0 as c7
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.ttt as c1
        from 
          students3 as ref_0
        where ref_0.student_id4 is NULL) as subq_0
    right join (select  
          ref_1.student_id3 as c0
        from 
          students as ref_1
        where ref_1.student_id2 is not NULL) as subq_1
    on (subq_1.c0 ^
-- 378769585
 subq_1.c0)
where (VALUES
-- 1638849108
(
      subq_1.c0) <>
-- 268598907
 case when (subq_0.c1 <>
-- 1910528474
 subq_0.c1) 
        and ((subq_1.c0 <
-- 1640002429
 subq_0.c1) 
          and (subq_1.c0 is NULL)) then case when (subq_0.c1 <
-- 695206560
 subq_0.c0) 
          and ((subq_0.c1 is not NULL) 
            or (subq_0.c1 /
-- 2144797622
 subq_0.c1)) then subq_0.c0 else subq_0.c0 end
         else case when (subq_0.c1 <
-- 695206560
 subq_0.c0) 
          and ((subq_0.c1 is not NULL) 
            or (subq_0.c1 /
-- 2144797622
 subq_0.c1)) then subq_0.c0 else subq_0.c0 end
         end
      ) 
  or (subq_0.c0 =
-- 824569343
 subq_0.c0)