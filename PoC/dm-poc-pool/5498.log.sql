WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    SOUNDEX
-- 1152332313
(
      cast(case when ((subq_0.c1 >=
-- 1273707662
 subq_0.c0) 
            or (subq_0.c1 is not NULL)) 
          and ((subq_0.c0 !=
-- 652055793
 subq_0.c0) 
            and (subq_0.c1 =
-- 815859315
 subq_0.c0)) then subq_0.c1 else subq_0.c1 end
         as DOUBLE)) as c1
  from 
    (select  
          ref_0.student_id as c0, 
          case when (EXISTS (
                select  
                    ref_1.student_id2 as c0, 
                    ref_1.student_id as c1
                  from 
                    students as ref_1
                  where ref_0.student_id <
-- 1420169790
 ref_1.student_id)) 
              and ((((ref_0.student_id <>
-- 142611409
 ref_0.student_id) 
                    or (EXISTS (
                      select  
                          ref_0.student_id as c0, 
                          (select student_id from students)
                             as c1, 
                          ref_0.student_id as c2, 
                          ref_0.student_id2 as c3, 
                          ref_0.student_id2 as c4
                        from 
                          students as ref_2
                        where ref_2.student_id2 LIKE
-- 111343390
 ref_0.student_id))) 
                  or (cast(null as DOUBLE) =
-- 815859315
 ref_0.student_id)) 
                or (ref_0.student_id LIKE
-- 1392042210
 ref_0.student_id)) then ref_0.student_id else ref_0.student_id end
             as c1
        from 
          students as ref_0
        where (ref_0.student_id <
-- 1420169790
 ref_0.student_id) 
          and (ref_0.student_id ==
-- 1669165879
 ref_0.student_id)) as subq_0
  where EXISTS (
    select  
        ref_3.student_id2 as c0
      from 
        students as ref_3
          inner join students as ref_4
            left join students as ref_5
            on ((ref_5.student_id <>
-- 142611409
 ref_4.student_id) 
                or ((ref_5.student_id is not NULL) 
                  or (((ref_4.student_id >
-- 1368676368
 (select student_id from students)
                          ) 
                      and (ref_5.student_id <=
-- 460431190
 subq_0.c1)) 
                    and ((select student_id from students)
                         >
-- 1368676368
 subq_0.c1))))
          on (subq_0.c1 >=
-- 1273707662
 ref_3.student_id)
      where ref_3.student_id2 is NULL))
select  
    subq_1.c9 as c0, 
    (select student_id2 from students)
       as c1, 
    subq_1.c12 as c2, 
    cast(coalesce(subq_1.c1,
      subq_1.c5) as DOUBLE) as c3, 
    subq_1.c11 as c4
  from 
    (select  
          ref_6.c0 as c0, 
          ref_6.c0 as c1, 
          ref_6.c0 as c2, 
          ref_7.c1 as c3, 
          ref_7.c1 as c4, 
          ref_6.c0 as c5, 
          ref_7.c1 as c6, 
          ref_6.c0 as c7, 
          case when ref_6.c0 !=
-- 652055793
 cast(null as DOUBLE) then ref_6.c0 else ref_6.c0 end
             as c8, 
          (select student_id from students)
             as c9, 
          ref_7.c1 as c10, 
          ref_7.c1 as c11, 
          ref_6.c0 as c12
        from 
          jennifer_0 as ref_6
            right join jennifer_0 as ref_7
            on (ref_7.c0 !=
-- 652055793
 ref_6.c0)
        where ref_7.c0 >
-- 1368676368
 (select student_id from students)
            ) as subq_1
  where cast(null as DOUBLE) >=
-- 1273707662
 subq_1.c7
