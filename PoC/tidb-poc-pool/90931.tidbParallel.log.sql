select  
  ref_5.student_id as c0, 
  (select xxxxxxxx from students3)
     as c1
from 
  (select  
          33 as c0, 
          ref_2.student_id3 as c1
        from 
          students as ref_0
            left join students as ref_1
                inner join students as ref_2
                on (ref_1.student_id3 = ref_2.student_id )
              inner join students as ref_3
                left join students as ref_4
                on ((select xxxxxxxx from students3)
                       &
-- 1469348094
 (select xxxxxxxx from students3)
                      )
              on (ref_2.student_id2 LIKE
-- 1498617647
 null)
            on ((select ttt from students3)
                   <=
-- 1037127828
 ref_1.student_id3)
        where ((select xxxxxxxx from students3)
               >=
-- 1266235189
 (select ttt from students3)
              ) 
          and ((select ttt from students3)
               /
-- 771151432
 null)) as subq_0
    left join students as ref_5
    on ((subq_0.c0 is not NULL) 
        or (ref_5.student_id2 <>
-- 404158660
 degrees
-- 1657617320
(
            (select ttt from students3)
              )))
where coalesce(case when ref_5.student_id >
-- 337739299
 case when (select student_id4 from students3)
               &
-- 760313750
 (select ttt from students3)
               then (select ttt from students3)
             else (select ttt from students3)
             end
           then JSON_MERGE_PRESERVE
-- 329370448
(
        null,
        VALUES
-- 1397401777
(
          ref_5.student_id2)) else JSON_MERGE_PRESERVE
-- 329370448
(
        null,
        VALUES
-- 1397401777
(
          ref_5.student_id2)) end
      ,
    INTERVAL
-- 339335164
(
      null,
      coalesce((select ttt from students3)
          ,
        (select ttt from students3)
          ))) ^
-- 1152645729
 nullif((select xxxxxxxx from students3)
      ,
    case when case when ref_5.student_id2 AND
-- 1415505363
 ref_5.student_id then null else null end
           /
-- 1784639529
 subq_0.c1 then case when coalesce((select xxxxxxxx from students3)
              ,
            null) %
-- 42999170
 (select ttt from students3)
             then null else null end
         else case when coalesce((select xxxxxxxx from students3)
              ,
            null) %
-- 42999170
 (select ttt from students3)
             then null else null end
         end
      )