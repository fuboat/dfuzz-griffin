WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2
  from 
    (select  
          ref_0.student_id as c0, 
          case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_1.student_id2 as c1
                from 
                  students as ref_1
                where (((ref_0.student_id is NULL) 
                      and (ref_0.student_id LIKE
-- 415522325
 ref_0.student_id)) 
                    or (ref_1.student_id >
-- 1528806445
 ref_0.student_id)) 
                  and (((1=1)) 
                    or (EXISTS (
                      select  
                          ref_0.student_id as c0, 
                          ref_1.student_id2 as c1, 
                          ref_0.student_id as c2, 
                          ref_2.student_id as c3
                        from 
                          students as ref_2
                        where ref_2.student_id ==
-- 1916250774
 ref_1.student_id)))) then ref_0.student_id2 else ref_0.student_id2 end
             as c1
        from 
          students as ref_0
        where ref_0.student_id is NULL) as subq_0
  where EXISTS (
    select  
        ref_3.student_id as c0, 
        subq_0.c1 as c1, 
        (select student_id from students)
           as c2, 
        subq_0.c1 as c3, 
        ref_3.student_id2 as c4, 
        ref_3.student_id2 as c5, 
        subq_0.c1 as c6, 
        ref_3.student_id as c7, 
        case when subq_0.c0 <
-- 1151297278
 subq_0.c0 then ref_3.student_id2 else ref_3.student_id2 end
           as c8, 
        subq_0.c1 as c9
      from 
        students as ref_3
      where MOD
-- 657103124
(
          cast(ref_3.student_id as DOUBLE),
          cast(case when (ref_3.student_id LIKE
-- 415522325
 ref_3.student_id) 
              or (subq_0.c1 is NULL) then ref_3.student_id else ref_3.student_id end
             as DOUBLE)) MOD
-- 695466127
 subq_0.c0))
select  
    ref_10.c1 as c0, 
    SEC_TO_TIME
-- 1390865725
(
      cast(cast(coalesce(ref_8.c0,
        ref_9.student_id) as DOUBLE) as DOUBLE)) as c1, 
    ref_10.c1 as c2, 
    ref_10.c2 as c3, 
    ref_8.c2 as c4, 
    ref_5.student_id as c5, 
    ref_10.c1 as c6
  from 
    students as ref_4
              left join students as ref_5
              on ((((select student_id from students)
                         is not NULL) 
                    or ((select student_id from students)
                         ==
-- 1916250774
 ref_4.student_id)) 
                  or ((1<>1)))
            inner join students as ref_6
            on ((1<>1))
          right join students as ref_7
          on (ref_7.student_id2 is NULL)
        inner join jennifer_0 as ref_8
            left join students as ref_9
            on (ref_8.c1 is NULL)
          left join jennifer_0 as ref_10
          on (ref_10.c1 <>
-- 1000372555
 ref_8.c1)
        on (ref_8.c1 >
-- 1528806445
 ref_7.student_id)
      left join students as ref_11
      on (EXISTS (
          select  
              93 as c0, 
              ref_4.student_id2 as c1, 
              ref_9.student_id2 as c2, 
              37 as c3, 
              ref_5.student_id as c4, 
              ref_6.student_id2 as c5
            from 
              students as ref_12
                inner join jennifer_0 as ref_13
                on (ref_8.c0 is NULL)
            where ref_13.c2 <
-- 1151297278
 cast(null as DOUBLE)))
  where ref_5.student_id2 LIKE
-- 1446648412
 ref_7.student_id2
