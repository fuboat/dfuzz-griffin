select  
  ref_1.student_id2 as c0
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5
        from 
          students as ref_0
        where LOAD_FILE
-- 19063328
(
            (select ttt from students3)
              ) <>
-- 1065103348
 null) as subq_0
    right join students as ref_1
    on (subq_0.c1 is NULL)
where TRUNCATE
-- 2065566092
(
    coalesce(case when subq_0.c4 /
-- 2103318776
 (select xxxxxxxx from students3)
             then nullif(null,
          coalesce((select xxxxxxxx from students3)
              ,
            null)) else nullif(null,
          coalesce((select xxxxxxxx from students3)
              ,
            null)) end
        ,
      null),
    VALUES
-- 925357509
(
      ref_1.student_id2)) ||
-- 1747844822
 json_object
-- 1130242671
(
    null,
    coalesce(nullif(null,
        coalesce(coalesce(null,
            (select xxxxxxxx from students3)
              ),
          case when ref_1.student_id *
-- 150122846
 null then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            )),
      (select xxxxxxxx from students3)
        ))