select  
  subq_0.c3 as c0, 
  LEFT
-- 1782436840
(
    cast(subq_0.c3 as DOUBLE),
    cast(subq_0.c3 as DOUBLE)) as c1, 
  REGEXP_REPLACE
-- 1469262009
(
    cast((select student_id2 from students)
       as TEXT),
    cast(cast(coalesce(ref_1.student_id,
      subq_0.c3) as DOUBLE) as DOUBLE)) as c2, 
  subq_0.c3 as c3, 
  subq_0.c4 as c4, 
  ref_1.student_id as c5
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id2 as c6
        from 
          students as ref_0
        where (((ref_0.student_id >
-- 1189641421
 ref_0.student_id) 
              and (ref_0.student_id <
-- 1957747793
 (select student_id from students)
                  )) 
            or ((select student_id2 from students)
                 is NULL)) 
          or ((select student_id2 from students)
               is not NULL)) as subq_0
    inner join students as ref_1
    on (SUBSTR
-- 1344247686
(
          cast(ref_1.student_id as DOUBLE),
          cast(subq_0.c3 as DOUBLE)) LIKE
-- 2044897763
 ExtractValue
-- 1687926652
(
          cast(subq_0.c3 as DOUBLE),
          cast(subq_0.c3 as DOUBLE)))
where subq_0.c3 <
-- 1957747793
 case when ((1=1)) 
      or ((EXISTS (
          select  
              subq_0.c0 as c0, 
              (select student_id2 from students)
                 as c1, 
              ref_3.student_id2 as c2, 
              ref_3.student_id as c3, 
              ref_2.student_id2 as c4, 
              ref_3.student_id as c5, 
              (select student_id from students)
                 as c6, 
              39 as c7, 
              ref_1.student_id as c8
            from 
              students as ref_2
                left join students as ref_3
                on (ref_1.student_id <=
-- 424238335
 subq_0.c3)
            where ref_1.student_id is not NULL)) 
        and (ref_1.student_id2 LIKE
-- 1102520059
 subq_0.c3)) then ref_1.student_id else ref_1.student_id end
    