WITH 
jennifer_0 AS (select  
    subq_0.c11 as c0, 
    subq_0.c8 as c1, 
    subq_0.c16 as c2, 
    subq_0.c8 as c3, 
    45 as c4
  from 
    (select  
          ref_1.student_id as c0, 
          case when EXISTS (
              select  
                  ref_4.student_id as c0, 
                  ref_1.student_id as c1, 
                  ref_0.student_id as c2, 
                  95 as c3, 
                  ref_4.student_id as c4
                from 
                  students as ref_4
                where ref_1.student_id LIKE
-- 2025554010
 cast(null as DOUBLE)) then ref_0.student_id else ref_0.student_id end
             as c1, 
          ref_0.student_id as c2, 
          98 as c3, 
          ref_1.student_id as c4, 
          ref_0.student_id as c5, 
          ref_1.student_id as c6, 
          ref_0.student_id as c7, 
          (select student_id from students)
             as c8, 
          ref_0.student_id as c9, 
          (select student_id from students)
             as c10, 
          ref_0.student_id as c11, 
          SEC_TO_TIME
-- 1528806445
(
            cast(ref_0.student_id as DOUBLE)) as c12, 
          case when (1<>1) then ref_0.student_id else ref_0.student_id end
             as c13, 
          ref_0.student_id as c14, 
          ref_1.student_id as c15, 
          cast(coalesce(ref_0.student_id,
            ref_1.student_id) as DOUBLE) as c16, 
          ref_1.student_id as c17, 
          ref_1.student_id as c18, 
          ref_1.student_id as c19
        from 
          students as ref_0
            inner join students as ref_1
            on (EXISTS (
                select  
                    ref_1.student_id as c0
                  from 
                    students as ref_2
                  where EXISTS (
                    select  
                        ref_0.student_id as c0
                      from 
                        students as ref_3
                      where ref_3.student_id is not NULL)))
        where COALESCE
-- 1766146081
(
            cast((select student_id from students)
               as DOUBLE),
            cast(ref_1.student_id as DOUBLE)) <>
-- 1250801052
 ref_1.student_id) as subq_0
  where cast(nullif(subq_0.c1,
      subq_0.c6) as DOUBLE) >
-- 1135771559
 (select student_id from students)
      )
select  
    (select student_id from students)
       as c0, 
    ref_8.student_id as c1
  from 
    students as ref_5
          left join students as ref_6
          on (ref_5.student_id = ref_6.student_id )
        inner join students as ref_7
            left join students as ref_8
              inner join jennifer_0 as ref_9
                right join students as ref_10
                on ((1=1))
              on ((1<>1))
            on (ref_8.student_id <
-- 245798898
 ref_9.c2)
          left join students as ref_11
          on (ref_9.c1 =
-- 452825171
 ref_10.student_id)
        on ((1=1))
      inner join jennifer_0 as ref_12
      on (ref_10.student_id ==
-- 1435218189
 ref_6.student_id)
  where (ref_9.c0 <
-- 245798898
 ref_12.c0) 
    and (ref_11.student_id is not NULL)
