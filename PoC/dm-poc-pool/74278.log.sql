select  
  subq_0.c1 as c0
from 
  (select  
        ref_2.student_id as c0, 
        ref_0.student_id2 as c1
      from 
        students as ref_0
          inner join students as ref_1
            left join students as ref_2
              left join students as ref_3
              on (ref_2.student_id !=
-- 2026820799
 ref_2.student_id)
            on ((1=1))
          on ((ref_2.student_id2 LIKE
-- 744970809
 ref_2.student_id) 
              or (ref_2.student_id <>
-- 1129643180
 ref_0.student_id))
      where ref_2.student_id2 is NULL) as subq_0
where (subq_0.c0 <>
-- 1129643180
 subq_0.c0) 
  or (EXISTS (
    select  
        subq_0.c0 as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2, 
        subq_0.c1 as c3, 
        REVERSE
-- 774693592
(
          cast(subq_0.c0 as DOUBLE)) as c4
      from 
        students as ref_4
      where (ref_4.student_id !=
-- 2026820799
 subq_0.c0) 
        or (EXISTS (
          select  
              subq_0.c1 as c0, 
              55 as c1, 
              subq_0.c1 as c2
            from 
              students as ref_5
                  left join students as ref_6
                  on (subq_0.c0 <>
-- 1129643180
 (select student_id from students)
                        )
                right join students as ref_7
                on ((1<>1))
            where (ref_7.student_id =
-- 1211687684
 subq_0.c0) 
              or ((((1<>1)) 
                  or ((select student_id from students)
                       is not NULL)) 
                or ((select student_id from students)
                     is NULL))))))