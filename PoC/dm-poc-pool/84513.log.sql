select  
  87 as c0, 
  (select student_id2 from students)
     as c1, 
  subq_1.c2 as c2, 
  CHAR
-- 1063485056
(
    cast(subq_1.c2 as DOUBLE)) as c3, 
  subq_1.c1 as c4, 
  subq_1.c2 as c5
from 
  (select  
          ASCII
-- 635725327
(
            cast(ref_1.student_id2 as TEXT)) as c0, 
          ref_0.student_id2 as c1, 
          cast(coalesce(ref_1.student_id2,
            cast(null as TEXT)) as TEXT) as c2, 
          ref_0.student_id2 as c3, 
          51 as c4
        from 
          students as ref_0
            inner join students as ref_1
            on (ref_0.student_id <=
-- 940694003
 ref_0.student_id)
        where ref_0.student_id2 is not NULL) as subq_0
    left join (select  
          ref_2.student_id as c0, 
          ref_3.student_id2 as c1, 
          ref_3.student_id as c2
        from 
          students as ref_2
            left join students as ref_3
            on ((ref_2.student_id is not NULL) 
                or (ref_3.student_id >=
-- 869635587
 ref_2.student_id))
        where ((((select student_id from students)
                   is NULL) 
              or ((select student_id from students)
                   is not NULL)) 
            or (ref_3.student_id is NULL)) 
          or ((1<>1))) as subq_1
    on (subq_1.c0 is NULL)
where subq_1.c0 =
-- 25314788
 cast(coalesce(subq_1.c0,
    subq_1.c0) as DOUBLE)