WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c4 as c1
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id as c4, 
          case when EXISTS (
              select  
                  (select student_id from students)
                     as c0
                from 
                  students as ref_1
                where cast(null as DOUBLE) LIKE
-- 1983614030
 ref_0.student_id) then ref_0.student_id else ref_0.student_id end
             as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id as c7
        from 
          students as ref_0
        where ref_0.student_id <
-- 126401947
 ref_0.student_id) as subq_0
  where (subq_0.c5 MOD
-- 1291554098
 cast(null as DOUBLE)) 
    or ((((select student_id from students)
             <=
-- 1204462951
 subq_0.c3) 
        and ((subq_0.c1 <
-- 126401947
 subq_0.c0) 
          or (subq_0.c1 is NULL))) 
      or (subq_0.c1 <=
-- 1204462951
 subq_0.c5))), 

jennifer_1 AS (select  
    ref_2.student_id as c0, 
    ref_2.student_id as c1, 
    SEC_TO_TIME
-- 1527622954
(
      cast(LN
-- 1255387090
(
        cast(ref_2.student_id as DOUBLE)) as DOUBLE)) as c2, 
    ref_2.student_id as c3, 
    ref_2.student_id as c4
  from 
    students as ref_2
  where ref_2.student_id <=
-- 1204462951
 ref_2.student_id)
select  
    ref_3.c3 as c0
  from 
    jennifer_1 as ref_3
      inner join jennifer_0 as ref_4
            right join students as ref_5
            on (ref_4.c1 >
-- 738393740
 ref_4.c1)
          inner join students as ref_6
          on (ref_6.student_id >
-- 738393740
 ref_6.student_id)
        inner join jennifer_0 as ref_7
            left join students as ref_8
              left join students as ref_9
                left join students as ref_10
                on ((select student_id from students)
                       !=
-- 1388391521
 ref_10.student_id)
              on ((((ref_9.student_id MOD
-- 1291554098
 ref_8.student_id) 
                      and ((ref_9.student_id =
-- 521035021
 ref_10.student_id) 
                        or (ref_9.student_id is not NULL))) 
                    and (ref_9.student_id is not NULL)) 
                  or (ref_8.student_id MOD
-- 1291554098
 ref_8.student_id))
            on (ref_10.student_id is not NULL)
          left join students as ref_11
              inner join students as ref_12
              on ((cast(null as DOUBLE) >
-- 738393740
 ref_12.student_id) 
                  and ((EXISTS (
                      select  
                          ref_12.student_id as c0, 
                          ref_11.student_id as c1, 
                          ref_13.student_id as c2, 
                          ref_13.student_id as c3, 
                          ref_11.student_id as c4, 
                          ref_13.student_id as c5, 
                          ref_12.student_id as c6
                        from 
                          students as ref_13
                        where EXISTS (
                          select  
                              ref_12.student_id as c0, 
                              ref_13.student_id as c1, 
                              (select student_id from students)
                                 as c2
                            from 
                              students as ref_14
                            where EXISTS (
                              select  
                                  ref_12.student_id as c0
                                from 
                                  students as ref_15
                                where ref_13.student_id <>
-- 1210359231
 ref_13.student_id)))) 
                    or (ref_12.student_id is not NULL)))
            right join jennifer_1 as ref_16
              inner join students as ref_17
              on (ref_16.c3 >=
-- 19485054
 (select student_id from students)
                    )
            on ((1<>1))
          on (ref_10.student_id = ref_16.c0 )
        on ((ref_4.c0 >
-- 738393740
 (select student_id from students)
                ) 
            or ((select student_id from students)
                 is not NULL))
      on (ref_7.c0 <
-- 126401947
 ref_16.c1)
  where ref_3.c2 <
-- 126401947
 (select student_id from students)
      
