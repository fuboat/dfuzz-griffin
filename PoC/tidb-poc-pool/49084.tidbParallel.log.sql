select  
  subq_1.c0 as c0, 
  subq_2.c3 as c1, 
  subq_0.c0 as c2, 
  subq_2.c2 as c3, 
  coalesce(subq_1.c0,
    subq_2.c1) as c4
from 
  (select  
            ref_0.student_id3 as c0
          from 
            students as ref_0
              left join students3 as ref_1
              on ((1<>1))
          where ref_0.student_id *
-- 1085280757
 ref_0.student_id3) as subq_0
      inner join (select  
            ref_2.student_id3 as c0
          from 
            students as ref_2
          where ref_2.student_id2 AND
-- 1554551236
 null) as subq_1
      on (LEFT
-- 1429801902
(
            subq_0.c0,
            (select ttt from students3)
              ) *
-- 547305418
 coalesce((select ttt from students3)
              ,
            null))
    left join (select  
          ref_3.student_id3 as c0, 
          ref_3.student_id as c1, 
          ref_3.student_id2 as c2, 
          (select student_id2 from students)
             as c3
        from 
          students as ref_3
        where ref_3.student_id3 is NULL) as subq_2
    on (null &
-- 804128865
 JSON_ARRAY
-- 1015551815
(
          subq_1.c0,
          (select ttt from students3)
            ))
where null =
-- 1217906454
 case when ((select ttt from students3)
           ^
-- 1093637714
 subq_2.c3) 
      or ((select xxxxxxxx from students3)
           >=
-- 2010275061
 nullif(null,
          (select xxxxxxxx from students3)
            )) then VALUES
-- 1380595288
(
      subq_2.c3) else VALUES
-- 1380595288
(
      subq_2.c3) end
    