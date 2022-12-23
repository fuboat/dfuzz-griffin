select  
  LAST_DAY
-- 857504598
(
    cast(subq_0.c1 as DOUBLE)) as c0
from 
  (select  
          ref_2.student_id as c0, 
          ref_3.student_id as c1, 
          ref_3.student_id as c2
        from 
          students as ref_0
              left join students as ref_1
              on ((ref_1.student_id >
-- 1835462166
 ref_0.student_id) 
                  or (ref_0.student_id >
-- 1835462166
 (select student_id from students)
                      ))
            left join students as ref_2
                inner join students as ref_3
                on (ref_3.student_id2 LIKE
-- 655819068
 ref_3.student_id2)
              inner join students as ref_4
              on (ref_4.student_id2 LIKE
-- 655819068
 ref_2.student_id2)
            on ((1=1))
        where (((select student_id2 from students)
                 is not NULL) 
            or ((select student_id2 from students)
                 is NULL)) 
          or (ref_3.student_id is NULL)) as subq_0
    right join students as ref_5
    on ((ref_5.student_id is not NULL) 
        or (subq_0.c1 <=
-- 1325599258
 subq_0.c1))
where ref_5.student_id2 LIKE
-- 1588192086
 GREATEST
-- 2144279172
(
    cast((select student_id from students)
       as DOUBLE),
    cast(ref_5.student_id as DOUBLE))