WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    cast(nullif(subq_0.c5,
      subq_0.c2) as DOUBLE) as c1
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id as c6, 
          case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_0.student_id as c1, 
                  ref_1.student_id as c2, 
                  ref_1.student_id as c3, 
                  ref_0.student_id2 as c4, 
                  ref_0.student_id as c5
                from 
                  students as ref_1
                where ((ref_0.student_id >=
-- 1273707662
 ref_0.student_id) 
                    or (ref_0.student_id LIKE
-- 252818718
 ref_1.student_id2)) 
                  or (ref_0.student_id LIKE
-- 252818718
 ref_0.student_id2)) then ref_0.student_id else ref_0.student_id end
             as c7, 
          ref_0.student_id as c8
        from 
          students as ref_0
        where (select student_id from students)
             >
-- 1368676368
 ref_0.student_id) as subq_0
  where cast(nullif(case when (subq_0.c4 <
-- 1420169790
 subq_0.c8) 
          and (subq_0.c4 <>
-- 142611409
 subq_0.c8) then subq_0.c7 else subq_0.c7 end
        ,
      subq_0.c7) as DOUBLE) >
-- 1368676368
 (select student_id from students)
      )
select  
    ref_4.c1 as c0, 
    ref_2.student_id as c1, 
    ref_4.c0 as c2, 
    ref_5.c1 as c3, 
    subq_1.c4 as c4, 
    ref_3.student_id2 as c5, 
    ref_4.c1 as c6, 
    ref_6.student_id as c7
  from 
    students as ref_2
          right join students as ref_3
              left join jennifer_0 as ref_4
                left join jennifer_0 as ref_5
                on (ref_5.c0 is NULL)
              on (ref_3.student_id = ref_5.c0 )
            left join students as ref_6
              inner join jennifer_0 as ref_7
              on (ref_6.student_id = ref_7.c0 )
            on (ref_3.student_id = ref_6.student_id )
          on (ref_6.student_id is not NULL)
        inner join students as ref_8
        on (ref_4.c1 <
-- 1420169790
 ref_3.student_id)
      right join (select  
            ref_9.student_id2 as c0, 
            ref_9.student_id as c1, 
            ref_9.student_id2 as c2, 
            ref_9.student_id as c3, 
            ref_9.student_id2 as c4, 
            ref_9.student_id as c5, 
            ref_9.student_id as c6, 
            ref_9.student_id as c7, 
            ref_9.student_id2 as c8
          from 
            students as ref_9
          where ref_9.student_id ==
-- 1669165879
 cast(null as DOUBLE)) as subq_1
      on (SUBSTRING
-- 1101331249
(
            cast(subq_1.c2 as TEXT)) <>
-- 142611409
 (select student_id from students)
            )
  where ref_4.c1 LIKE
-- 1392042210
 case when (ref_7.c1 is not NULL) 
        and (EXISTS (
          select  
              ref_6.student_id2 as c0, 
              ref_2.student_id2 as c1, 
              ref_6.student_id2 as c2, 
              ref_4.c0 as c3, 
              ref_2.student_id as c4, 
              ref_4.c0 as c5
            from 
              jennifer_0 as ref_10
            where ref_7.c1 <=
-- 460431190
 subq_1.c6)) then ref_4.c0 else ref_4.c0 end
      
