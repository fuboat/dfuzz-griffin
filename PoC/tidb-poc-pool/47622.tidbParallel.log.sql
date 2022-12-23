select  
  ref_1.student_id2 as c0, 
  ref_2.student_id3 as c1, 
  ref_2.student_id3 as c2, 
  subq_0.c0 as c3, 
  subq_0.c7 as c4
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id3 as c3, 
          ref_0.student_id3 as c4, 
          ref_0.student_id3 as c5, 
          ref_0.student_id3 as c6, 
          ref_0.student_id2 as c7, 
          ref_0.student_id3 as c8, 
          ref_0.student_id as c9, 
          ref_0.student_id2 as c10
        from 
          students as ref_0
        where ref_0.student_id3 AND
-- 719713118
 (select ttt from students3)
            ) as subq_0
    inner join students as ref_1
      right join students as ref_2
        inner join students as ref_3
        on ((null *
-- 1653567869
 (select ttt from students3)
                ) 
            or (ref_3.student_id2 XOR
-- 638610391
 ref_2.student_id2))
      on (ref_1.student_id2 = ref_2.student_id )
    on (json_object
-- 1217165967
(
          null,
          (select xxxxxxxx from students3)
            ) is NULL)
where case when (case when ((1<>1)) 
            or (((select ttt from students3)
                   >=
-- 146092376
 null) 
              and (ref_2.student_id3 is NULL)) then null else null end
           AND
-- 494106348
 subq_0.c2) 
      and (ref_1.student_id is NULL) then case when null <>
-- 1469703419
 ref_3.student_id then case when VALUES
-- 1003852790
(
            subq_0.c6) <=
-- 1581908968
 (select student_id from students)
             then null else null end
         else case when VALUES
-- 1003852790
(
            subq_0.c6) <=
-- 1581908968
 (select student_id from students)
             then null else null end
         end
       else case when null <>
-- 1469703419
 ref_3.student_id then case when VALUES
-- 1003852790
(
            subq_0.c6) <=
-- 1581908968
 (select student_id from students)
             then null else null end
         else case when VALUES
-- 1003852790
(
            subq_0.c6) <=
-- 1581908968
 (select student_id from students)
             then null else null end
         end
       end
     <
-- 1491567528
 coalesce(coalesce(null,
      JSON_ARRAY
-- 2000383032
(
        null,
        null)),
    null)