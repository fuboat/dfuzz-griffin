select  
  ref_1.student_id2 as c0, 
  case when (select xxxxxxxx from students3)
         |
-- 722480751
 JSON_REMOVE
-- 2013419716
(
        84,
        subq_0.c4) then 75 else 75 end
     as c1, 
  (select student_id4 from students3)
     as c2, 
  ref_1.student_id as c3, 
  ref_1.student_id2 as c4, 
  subq_0.c4 as c5, 
  subq_0.c6 as c6
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id3 as c7, 
          ref_0.student_id as c8
        from 
          students as ref_0
        where (1=1)) as subq_0
    left join students as ref_1
    on (42 is NULL)
where ((select student_id4 from students3)
       >=
-- 268323726
 coalesce(JSON_MERGE_PATCH
-- 1024641629
(
        ref_1.student_id,
        subq_0.c3),
      (select xxxxxxxx from students3)
        )) 
  or (subq_0.c3 &
-- 1950622654
 coalesce(VALUES
-- 1061661180
(
        ref_1.student_id3),
      case when ref_1.student_id =
-- 2110122439
 case when (select xxxxxxxx from students3)
                 ||
-- 718560540
 subq_0.c2 then (select ttt from students3)
               else (select ttt from students3)
               end
             then (select ttt from students3)
           else (select ttt from students3)
           end
        ))