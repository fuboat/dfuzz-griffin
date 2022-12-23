select  
  ref_7.student_id as c0, 
  subq_1.c0 as c1
from 
  (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id as c1, 
          ref_2.student_id as c2, 
          ref_3.student_id as c3, 
          ref_1.student_id2 as c4, 
          (select student_id from students)
             as c5, 
          ref_3.student_id as c6, 
          ref_2.student_id2 as c7
        from 
          students as ref_0
            right join students as ref_1
              inner join students as ref_2
                left join students as ref_3
                on (ref_2.student_id = ref_3.student_id )
              on (ref_1.student_id >
-- 1368676368
 ref_2.student_id)
            on ((ref_2.student_id <
-- 1420169790
 ref_3.student_id) 
                and (((ref_3.student_id2 is NULL) 
                    or (EXISTS (
                      select  
                          ref_1.student_id as c0, 
                          ref_0.student_id as c1, 
                          34 as c2, 
                          ref_2.student_id2 as c3, 
                          3 as c4, 
                          ref_1.student_id2 as c5, 
                          ref_4.student_id2 as c6, 
                          70 as c7, 
                          ref_0.student_id as c8, 
                          (select student_id2 from students)
                             as c9, 
                          ref_3.student_id as c10, 
                          ref_0.student_id as c11, 
                          ref_1.student_id2 as c12
                        from 
                          students as ref_4
                        where (1<>1)))) 
                  or ((ref_3.student_id LIKE
-- 1392042210
 ref_0.student_id) 
                    or (ref_0.student_id ==
-- 1669165879
 ref_3.student_id))))
        where (ref_2.student_id !=
-- 652055793
 cast(null as DOUBLE)) 
          or (((1=1)) 
            and (ref_3.student_id <
-- 1420169790
 ref_2.student_id))) as subq_0
    left join students as ref_5
          right join (select  
                ref_6.student_id2 as c0, 
                ref_6.student_id2 as c1, 
                ref_6.student_id as c2, 
                ref_6.student_id2 as c3
              from 
                students as ref_6
              where ref_6.student_id is NULL) as subq_1
          on (subq_1.c3 LIKE
-- 111343390
 subq_1.c2)
        inner join students as ref_7
        on (ref_7.student_id2 is NULL)
      inner join (select  
              ref_8.student_id as c0, 
              ref_8.student_id as c1
            from 
              students as ref_8
            where (((select student_id from students)
                     >=
-- 1273707662
 ref_8.student_id) 
                or ((select student_id from students)
                     is NULL)) 
              or ((select student_id from students)
                   =
-- 815859315
 (select student_id from students)
                  )) as subq_2
        inner join students as ref_9
        on (EXISTS (
            select  
                ref_10.student_id as c0
              from 
                students as ref_10
              where subq_2.c0 >=
-- 1273707662
 subq_2.c1))
      on (subq_1.c2 is not NULL)
    on ((ref_7.student_id2 is NULL) 
        and ((select student_id from students)
             <=
-- 460431190
 subq_2.c1))
where (case when ref_9.student_id2 is not NULL then ref_9.student_id else ref_9.student_id end
       <=
-- 460431190
 case when subq_2.c1 =
-- 815859315
 subq_2.c0 then ref_5.student_id else ref_5.student_id end
      ) 
  and (case when (ref_9.student_id LIKE
-- 1392042210
 (select student_id from students)
            ) 
        or (((select student_id from students)
               MOD
-- 1772054180
 subq_1.c2) 
          and ((1=1))) then subq_0.c2 else subq_0.c2 end
       >=
-- 1273707662
 subq_2.c1)