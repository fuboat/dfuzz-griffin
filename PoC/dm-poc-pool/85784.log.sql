select  
  SUBSTRING
-- 410407814
(
    cast(case when cast(null as TEXT) LIKE
-- 498709779
 cast(coalesce((select student_id from students)
            ,
          (select student_id from students)
            ) as DOUBLE) then cast(coalesce(cast(null as DOUBLE),
        cast(null as DOUBLE)) as DOUBLE) else cast(coalesce(cast(null as DOUBLE),
        cast(null as DOUBLE)) as DOUBLE) end
       as DOUBLE)) as c0, 
  subq_0.c2 as c1, 
  subq_0.c2 as c2, 
  subq_0.c2 as c3, 
  subq_0.c1 as c4, 
  case when (select student_id from students)
         <
-- 1496276840
 (select student_id from students)
         then subq_0.c2 else subq_0.c2 end
     as c5, 
  22 as c6
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_1.student_id2 as c1, 
        (select student_id2 from students)
           as c2, 
        ref_0.student_id2 as c3
      from 
        students as ref_0
          right join students as ref_1
          on (ref_0.student_id >=
-- 1577704748
 ref_1.student_id)
      where (ref_1.student_id <
-- 1496276840
 (select student_id from students)
            ) 
        or (((select student_id from students)
               is NULL) 
          or (((select student_id from students)
                 is not NULL) 
            or (EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_2.student_id as c1, 
                  ref_0.student_id2 as c2, 
                  ref_0.student_id as c3, 
                  (select student_id2 from students)
                     as c4
                from 
                  students as ref_2
                where ref_0.student_id2 LIKE
-- 498709779
 ref_1.student_id))))) as subq_0
where cast(coalesce(case when (select student_id from students)
           is NULL then cast(null as DOUBLE) else cast(null as DOUBLE) end
      ,
    cast(null as DOUBLE)) as DOUBLE) <
-- 1496276840
 (select student_id from students)
    