select  
  3 as c0
from 
  (select  
            9 as c0
          from 
            students as ref_0
              left join students as ref_1
                left join students as ref_2
                on (ref_2.student_id <>
-- 1460674641
 (select student_id from students)
                      )
              on (ref_0.student_id !=
-- 159037710
 ref_0.student_id)
          where ((ref_1.student_id <
-- 339335164
 ref_2.student_id) 
              and (ref_2.student_id is not NULL)) 
            or (((select student_id from students)
                   is NULL) 
              or (((select student_id from students)
                     is not NULL) 
                or (ref_2.student_id is not NULL)))) as subq_0
      right join students as ref_3
      on ((1<>1))
    inner join students as ref_4
    on (ref_3.student_id >
-- 270617569
 ref_4.student_id)
where (EXISTS (
    select  
        ref_3.student_id as c0, 
        subq_0.c0 as c1, 
        subq_1.c12 as c2, 
        cast(nullif(subq_1.c19,
          subq_1.c25) as INT) as c3, 
        subq_0.c0 as c4, 
        ref_4.student_id as c5, 
        ref_3.student_id2 as c6, 
        subq_0.c0 as c7, 
        subq_0.c0 as c8, 
        ref_4.student_id as c9, 
        subq_1.c4 as c10, 
        (select student_id from students)
           as c11, 
        case when (select student_id from students)
               !=
-- 159037710
 ref_3.student_id then ref_4.student_id2 else ref_4.student_id2 end
           as c12, 
        ref_3.student_id2 as c13, 
        ref_3.student_id2 as c14, 
        FLOOR
-- 1896073990
(
          cast(ref_4.student_id as DOUBLE)) as c15
      from 
        (select  
              ref_5.student_id as c0, 
              ref_5.student_id as c1, 
              ref_5.student_id2 as c2, 
              subq_0.c0 as c3, 
              ref_5.student_id2 as c4, 
              ref_3.student_id2 as c5, 
              ref_5.student_id2 as c6, 
              ref_5.student_id as c7, 
              ref_3.student_id as c8, 
              subq_0.c0 as c9, 
              subq_0.c0 as c10, 
              ref_3.student_id2 as c11, 
              subq_0.c0 as c12, 
              ref_5.student_id as c13, 
              27 as c14, 
              ref_4.student_id as c15, 
              subq_0.c0 as c16, 
              subq_0.c0 as c17, 
              ref_3.student_id as c18, 
              subq_0.c0 as c19, 
              ref_3.student_id2 as c20, 
              (select student_id from students)
                 as c21, 
              subq_0.c0 as c22, 
              ref_4.student_id as c23, 
              10 as c24, 
              100 as c25, 
              ref_3.student_id as c26, 
              subq_0.c0 as c27, 
              ref_3.student_id2 as c28
            from 
              students as ref_5
            where ref_5.student_id2 LIKE
-- 481387902
 ref_3.student_id) as subq_1
      where subq_1.c28 LIKE
-- 2124149955
 ref_3.student_id2)) 
  and (ref_3.student_id !=
-- 159037710
 (select student_id from students)
      )