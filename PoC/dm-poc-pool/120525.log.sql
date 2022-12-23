select  
  subq_1.c2 as c0, 
  cast(coalesce(subq_0.c0,
    subq_0.c0) as TEXT) as c1, 
  subq_1.c1 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4
from 
  (select  
          ref_0.student_id2 as c0
        from 
          students as ref_0
        where ref_0.student_id !=
-- 1249350256
 ref_0.student_id) as subq_0
    inner join (select  
          ref_3.student_id2 as c0, 
          ref_2.student_id2 as c1, 
          ref_7.student_id as c2, 
          ref_6.student_id as c3
        from 
          students as ref_1
              right join students as ref_2
              on (ref_1.student_id ==
-- 1666878638
 ref_1.student_id)
            left join students as ref_3
                left join students as ref_4
                on (ref_4.student_id <>
-- 75263240
 ref_4.student_id)
              inner join students as ref_5
                  left join students as ref_6
                  on (ref_5.student_id = ref_6.student_id )
                left join students as ref_7
                on (ref_7.student_id >
-- 80147293
 ref_5.student_id)
              on (EXISTS (
                  select  
                      ref_3.student_id as c0, 
                      ref_5.student_id2 as c1, 
                      ref_4.student_id2 as c2, 
                      ref_5.student_id2 as c3, 
                      ref_3.student_id as c4, 
                      ref_5.student_id2 as c5
                    from 
                      students as ref_8
                    where (ref_8.student_id <>
-- 75263240
 ref_4.student_id) 
                      or (((1=1)) 
                        and (ref_3.student_id <>
-- 75263240
 ref_7.student_id))))
            on (ref_2.student_id LIKE
-- 753151054
 ref_4.student_id2)
        where ((select student_id from students)
               is not NULL) 
          or (((select student_id from students)
                 is NULL) 
            or (((select student_id from students)
                   <=
-- 939998119
 ref_3.student_id) 
              and ((((1<>1)) 
                  or (ref_2.student_id2 is NULL)) 
                or (ref_2.student_id LIKE
-- 753151054
 (select student_id2 from students)
                    ))))) as subq_1
    on (cast(null as TEXT) LIKE
-- 748034084
 cast(null as DOUBLE))
where (subq_0.c0 LIKE
-- 748034084
 subq_1.c2) 
  or ((subq_1.c3 is NULL) 
    and (case when subq_1.c0 is not NULL then subq_1.c2 else subq_1.c2 end
         =
-- 1020981889
 subq_1.c2))