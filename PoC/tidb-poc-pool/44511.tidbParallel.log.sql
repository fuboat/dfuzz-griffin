select  
  case when subq_0.c1 <=
-- 1342709943
 coalesce(null,
        (select xxxxxxxx from students3)
          ) then subq_0.c0 else subq_0.c0 end
     as c0, 
  subq_0.c1 as c1
from 
  (select  
        ref_1.student_id2 as c0, 
        ref_1.student_id as c1
      from 
        students as ref_0
          left join students as ref_1
          on (ref_0.student_id3 >
-- 1439646991
 null)
      where (select ttt from students3)
           =
-- 782433444
 JSON_MERGE_PATCH
-- 1128054390
(
          ref_0.student_id2,
          null)) as subq_0
where case when (null ||
-- 160720214
 SHA1
-- 1908792549
(
          65)) 
      and ((subq_0.c1 &
-- 426704581
 VALUES
-- 2002477583
(
            subq_0.c0)) 
        or (subq_0.c0 is NULL)) then case when (1<>1) then nullif((select ttt from students3)
          ,
        null) else nullif((select ttt from students3)
          ,
        null) end
       else case when (1<>1) then nullif((select ttt from students3)
          ,
        null) else nullif((select ttt from students3)
          ,
        null) end
       end
     %
-- 493902918
 (select student_id4 from students3)
    