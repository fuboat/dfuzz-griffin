select  
  subq_2.c1 as c0, 
  ref_1.student_id as c1, 
  subq_2.c0 as c2, 
  subq_2.c1 as c3, 
  (select student_id from students)
     as c4, 
  cast(nullif(ref_6.student_id,
    subq_0.c6) as DOUBLE) as c5, 
  subq_1.c0 as c6
from 
  (select  
            ref_0.student_id2 as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id2 as c2, 
            89 as c3, 
            ref_0.student_id2 as c4, 
            ref_0.student_id as c5, 
            ref_0.student_id as c6
          from 
            students as ref_0
          where (ref_0.student_id >
-- 1123735140
 ref_0.student_id) 
            and (ref_0.student_id LIKE
-- 1622595011
 ref_0.student_id)) as subq_0
      inner join students as ref_1
      on ((select student_id from students)
             =
-- 1932649716
 cast(null as DOUBLE))
    right join (select  
            ref_3.student_id2 as c0, 
            72 as c1, 
            ref_2.student_id2 as c2, 
            ref_3.student_id as c3
          from 
            students as ref_2
              right join students as ref_3
              on (EXISTS (
                  select  
                      ref_4.student_id2 as c0
                    from 
                      students as ref_4
                    where ref_2.student_id is not NULL))
          where (((select student_id from students)
                   is NULL) 
              or (ref_2.student_id is not NULL)) 
            or ((select student_id from students)
                 ==
-- 606189876
 (select student_id from students)
                )) as subq_1
      left join (select  
              (select student_id2 from students)
                 as c0, 
              ref_5.student_id2 as c1
            from 
              students as ref_5
            where ref_5.student_id >=
-- 2023159745
 ref_5.student_id) as subq_2
        inner join students as ref_6
        on (ref_6.student_id MOD
-- 353350916
 ref_6.student_id)
      on ((1<>1))
    on (ref_1.student_id = subq_1.c3 )
where (select student_id from students)
     is NULL