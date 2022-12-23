select  
  INET6_NTOA
-- 1268632557
(
    coalesce(subq_0.c0,
      20)) as c0
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id3 as c3
        from 
          students as ref_0
        where ref_0.student_id3 =
-- 2001229904
 null) as subq_0
    right join students as ref_1
    on (subq_0.c2 >=
-- 1277849958
 subq_0.c3)
where VALUES
-- 1851329519
(
    ref_1.student_id) /
-- 1784639529
 case when ref_1.student_id2 is NULL then case when subq_0.c2 ^
-- 235745791
 subq_0.c0 then UUID_TO_BIN
-- 423399815
(
        (select ttt from students3)
          ) else UUID_TO_BIN
-- 423399815
(
        (select ttt from students3)
          ) end
       else case when subq_0.c2 ^
-- 235745791
 subq_0.c0 then UUID_TO_BIN
-- 423399815
(
        (select ttt from students3)
          ) else UUID_TO_BIN
-- 423399815
(
        (select ttt from students3)
          ) end
       end
    