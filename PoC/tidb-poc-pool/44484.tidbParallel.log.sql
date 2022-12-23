select  
  ref_2.student_id3 as c0, 
  2 as c1, 
  subq_0.c1 as c2
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id2 as c2
        from 
          students as ref_0
        where (28 <
-- 706630164
 null) 
          and (ref_0.student_id3 *
-- 932722709
 (select xxxxxxxx from students3)
              )) as subq_0
    inner join students as ref_1
      left join students as ref_2
      on ((1=1))
    on ((null >=
-- 1414629910
 null) 
        or (ref_2.student_id <>
-- 697306536
 VALUES
-- 140966949
(
            subq_0.c2)))
where (select ttt from students3)
     <=
-- 2009076908
 JSON_STORAGE_SIZE
-- 286562678
(
    ref_2.student_id)