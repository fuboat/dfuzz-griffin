WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_1.student_id as c1, 
                  ref_1.student_id2 as c2, 
                  ref_0.student_id as c3, 
                  (select student_id2 from students)
                     as c4
                from 
                  students as ref_1
                where ((ref_0.student_id2 LIKE
-- 1102520059
 cast(null as DOUBLE)) 
                    and (EXISTS (
                      select  
                          ref_2.student_id as c0, 
                          ref_0.student_id as c1, 
                          ref_0.student_id2 as c2, 
                          ref_0.student_id2 as c3, 
                          ref_0.student_id2 as c4, 
                          ref_0.student_id as c5
                        from 
                          students as ref_2
                        where ((EXISTS (
                              select  
                                  ref_3.student_id2 as c0, 
                                  ref_2.student_id2 as c1, 
                                  ref_2.student_id as c2, 
                                  ref_0.student_id as c3, 
                                  ref_2.student_id2 as c4
                                from 
                                  students as ref_3
                                where ref_0.student_id ==
-- 596516649
 ref_0.student_id)) 
                            or (ref_1.student_id <=
-- 424238335
 ref_2.student_id)) 
                          and (ref_2.student_id MOD
-- 1967513926
 ref_2.student_id)))) 
                  or (ref_1.student_id is NULL)) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where ref_0.student_id LIKE
-- 783368690
 ref_0.student_id2) as subq_0
  where (((subq_0.c0 >
-- 1189641421
 subq_0.c0) 
        and (subq_0.c0 is not NULL)) 
      or (((((subq_0.c0 LIKE
-- 1350490027
 subq_0.c0) 
              or (EXISTS (
                select  
                    ref_4.student_id as c0, 
                    11 as c1, 
                    ref_4.student_id2 as c2, 
                    (select student_id2 from students)
                       as c3, 
                    (select student_id2 from students)
                       as c4, 
                    ref_4.student_id as c5, 
                    subq_0.c0 as c6, 
                    subq_0.c0 as c7, 
                    subq_0.c0 as c8, 
                    ref_4.student_id2 as c9, 
                    subq_0.c0 as c10, 
                    ref_4.student_id as c11, 
                    ref_4.student_id as c12, 
                    subq_0.c0 as c13, 
                    (select student_id from students)
                       as c14, 
                    subq_0.c0 as c15, 
                    ref_4.student_id2 as c16, 
                    subq_0.c0 as c17, 
                    ref_4.student_id as c18, 
                    subq_0.c0 as c19, 
                    ref_4.student_id as c20, 
                    53 as c21
                  from 
                    students as ref_4
                  where (1<>1)))) 
            and (subq_0.c0 LIKE
-- 783368690
 cast(null as TEXT))) 
          and ((select student_id2 from students)
               is NULL)) 
        and (subq_0.c0 <>
-- 719885386
 subq_0.c0))) 
    and (subq_0.c0 <>
-- 719885386
 subq_0.c0))
select  
    ref_5.c0 as c0, 
    ref_5.c0 as c1, 
    71 as c2, 
    cast(nullif(ref_5.c0,
      ref_5.c0) as DOUBLE) as c3, 
    RTRIM
-- 950390868
(
      cast((select student_id2 from students)
         as TEXT)) as c4, 
    ref_5.c0 as c5, 
    ref_5.c0 as c6, 
    ref_5.c0 as c7, 
    ref_5.c0 as c8, 
    ref_5.c0 as c9
  from 
    jennifer_0 as ref_5
  where ((case when EXISTS (
            select  
                ref_6.student_id2 as c0, 
                ref_6.student_id as c1, 
                ref_6.student_id2 as c2, 
                ref_5.c0 as c3, 
                ref_5.c0 as c4
              from 
                students as ref_6
              where ref_6.student_id LIKE
-- 783368690
 ref_6.student_id2) then cast(null as TEXT) else cast(null as TEXT) end
           LIKE
-- 2044897763
 case when EXISTS (
            select  
                ref_7.c0 as c0, 
                ref_7.c0 as c1, 
                (select student_id2 from students)
                   as c2, 
                ref_5.c0 as c3, 
                ref_7.c0 as c4, 
                ref_7.c0 as c5, 
                ref_5.c0 as c6, 
                ref_7.c0 as c7
              from 
                jennifer_0 as ref_7
              where ref_5.c0 LIKE
-- 1350490027
 ref_5.c0) then cast(null as TEXT) else cast(null as TEXT) end
          ) 
      and (EXISTS (
        select  
            ref_5.c0 as c0, 
            ref_9.student_id as c1, 
            ref_5.c0 as c2
          from 
            students as ref_8
                left join students as ref_9
                on ((1<>1))
              right join students as ref_10
              on (ref_8.student_id =
-- 1649760492
 ref_10.student_id)
          where ref_9.student_id2 is not NULL))) 
    or (ref_5.c0 is not NULL)
