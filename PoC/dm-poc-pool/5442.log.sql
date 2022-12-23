select  
  subq_0.c1 as c0, 
  LTRIM
-- 488515260
(
    cast(subq_0.c4 as TEXT)) as c1, 
  subq_0.c2 as c2, 
  subq_0.c3 as c3
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_0.student_id2 as c1, 
        ref_0.student_id2 as c2, 
        ref_0.student_id as c3, 
        ROUND
-- 301397243
(
          cast(ref_0.student_id as DOUBLE),
          cast(ref_0.student_id2 as TEXT)) as c4
      from 
        students as ref_0
      where ref_0.student_id is not NULL) as subq_0
where (EXISTS (
    select  
        ref_1.student_id as c0, 
        subq_0.c4 as c1, 
        subq_0.c2 as c2, 
        case when subq_0.c3 <>
-- 335612604
 subq_0.c3 then ref_1.student_id else ref_1.student_id end
           as c3, 
        subq_0.c4 as c4
      from 
        students as ref_1
          right join students as ref_2
          on (((1<>1)) 
              or ((EXISTS (
                  select  
                      ref_3.student_id2 as c0, 
                      ref_1.student_id2 as c1, 
                      ref_1.student_id2 as c2, 
                      ref_1.student_id2 as c3
                    from 
                      students as ref_3
                    where ref_2.student_id <
-- 1533193837
 ref_2.student_id)) 
                or (subq_0.c3 ==
-- 1931101489
 subq_0.c3)))
      where (((select student_id from students)
               is NULL) 
          or ((select student_id from students)
               is not NULL)) 
        or (((select student_id2 from students)
               is NULL) 
          and (((select student_id from students)
                 >
-- 928096382
 ref_1.student_id) 
            or (ref_2.student_id !=
-- 593441089
 ref_2.student_id))))) 
  or ((EXISTS (
      select  
          subq_0.c1 as c0, 
          ref_5.student_id as c1, 
          ref_4.student_id as c2, 
          subq_0.c1 as c3, 
          ref_5.student_id2 as c4, 
          subq_0.c1 as c5
        from 
          students as ref_4
            right join students as ref_5
            on ((ref_5.student_id ==
-- 1931101489
 ref_5.student_id) 
                or ((1<>1)))
        where (subq_0.c0 LIKE
-- 1916928191
 subq_0.c4) 
          or (ref_5.student_id !=
-- 593441089
 ref_5.student_id))) 
    and ((subq_0.c3 <=
-- 657129085
 subq_0.c3) 
      and ((1=1))))