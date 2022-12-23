select  
  subq_0.c4 as c0, 
  subq_0.c0 as c1, 
  subq_0.c1 as c2
from 
  (select  
          (select student_id from students)
             as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id as c6, 
          cast(coalesce(55,
            36) as INT) as c7
        from 
          students as ref_0
        where ((1<>1)) 
          or ((1<>1))) as subq_0
    left join (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id as c1, 
          ref_2.student_id2 as c2, 
          ref_1.student_id as c3, 
          53 as c4, 
          ref_1.student_id as c5, 
          ref_1.student_id as c6, 
          1 as c7, 
          ref_2.student_id as c8
        from 
          students as ref_1
            right join students as ref_2
            on ((ref_2.student_id >=
-- 982200918
 ref_2.student_id) 
                or ((1<>1)))
        where ((ref_1.student_id =
-- 580422199
 ref_1.student_id) 
            or (((select student_id2 from students)
                   is not NULL) 
              or (ref_2.student_id is NULL))) 
          or (((((select student_id from students)
                     >
-- 333394793
 (select student_id from students)
                    ) 
                and (ref_2.student_id2 LIKE
-- 1685662164
 ref_2.student_id)) 
              or ((select student_id from students)
                   >
-- 333394793
 ref_1.student_id)) 
            or ((select student_id2 from students)
                 is NULL))) as subq_1
    on (subq_1.c6 is not NULL)
where subq_0.c4 LIKE
-- 900347851
 subq_0.c4