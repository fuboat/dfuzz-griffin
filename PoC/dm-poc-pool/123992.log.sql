WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4
  from 
    (select  
          case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_0.student_id as c1
                from 
                  students as ref_1
                where ((ref_1.student_id is not NULL) 
                    and (((((1=1)) 
                          and (cast(null as DOUBLE) LIKE
-- 1523958425
 ref_1.student_id2)) 
                        and ((1=1))) 
                      and ((EXISTS (
                          select  
                              ref_1.student_id2 as c0, 
                              ref_1.student_id as c1, 
                              ref_2.student_id2 as c2
                            from 
                              students as ref_2
                            where ref_1.student_id is not NULL)) 
                        and (ref_1.student_id !=
-- 2019271173
 cast(null as DOUBLE))))) 
                  and (ref_1.student_id <>
-- 1068250649
 ref_1.student_id)) then ref_0.student_id2 else ref_0.student_id2 end
             as c0
        from 
          students as ref_0
        where ref_0.student_id <
-- 878262431
 ref_0.student_id) as subq_0
  where ((1=1)) 
    and ((EXISTS (
        select  
            ref_3.student_id2 as c0, 
            ref_3.student_id as c1, 
            subq_0.c0 as c2
          from 
            students as ref_3
          where EXISTS (
            select  
                ref_3.student_id2 as c0, 
                ref_3.student_id as c1
              from 
                students as ref_4
              where ref_3.student_id !=
-- 2019271173
 ref_4.student_id))) 
      or (((EXISTS (
            select  
                ref_5.student_id as c0, 
                subq_0.c0 as c1, 
                ref_5.student_id as c2, 
                subq_0.c0 as c3, 
                ref_5.student_id as c4, 
                subq_0.c0 as c5, 
                ref_5.student_id2 as c6, 
                ref_5.student_id as c7
              from 
                students as ref_5
              where (select student_id from students)
                   =
-- 24798203
 ref_5.student_id)) 
          and (subq_0.c0 is NULL)) 
        or ((1<>1))))), 

jennifer_1 AS (select  
    LEAST
-- 838426270
(
      cast(subq_1.c0 as TEXT),
      cast(case when subq_1.c1 <=
-- 1065066623
 subq_1.c1 then (select student_id from students)
           else (select student_id from students)
           end
         as DOUBLE)) as c0, 
    subq_1.c1 as c1, 
    subq_1.c1 as c2, 
    cast(coalesce(subq_1.c0,
      subq_1.c0) as TEXT) as c3, 
    subq_1.c0 as c4, 
    subq_1.c0 as c5, 
    (select student_id2 from students)
       as c6
  from 
    (select  
          ref_6.student_id2 as c0, 
          ref_6.student_id as c1
        from 
          students as ref_6
        where ref_6.student_id !=
-- 2019271173
 ref_6.student_id) as subq_1
  where (1<>1))
select  
    subq_2.c10 as c0, 
    ref_8.c1 as c1, 
    subq_2.c14 as c2, 
    subq_3.c0 as c3, 
    subq_4.c0 as c4, 
    subq_4.c1 as c5, 
    REGEXP_LIKE
-- 368370984
(
      cast(subq_2.c2 as TEXT),
      cast(subq_2.c11 as TEXT)) as c6, 
    ref_8.c3 as c7, 
    subq_4.c0 as c8, 
    subq_2.c10 as c9, 
    CONCAT_WS
-- 824463952
(
      cast(subq_3.c0 as DOUBLE),
      cast(subq_3.c0 as DOUBLE)) as c10, 
    subq_4.c2 as c11, 
    ref_8.c2 as c12, 
    (select student_id2 from students)
       as c13
  from 
    (select  
              ref_7.c0 as c0, 
              ref_7.c1 as c1, 
              ref_7.c4 as c2, 
              ref_7.c2 as c3, 
              ref_7.c0 as c4, 
              ref_7.c0 as c5, 
              ref_7.c3 as c6, 
              ref_7.c3 as c7, 
              (select student_id2 from students)
                 as c8, 
              ref_7.c0 as c9, 
              ref_7.c1 as c10, 
              (select student_id2 from students)
                 as c11, 
              ref_7.c1 as c12, 
              ref_7.c3 as c13, 
              ref_7.c2 as c14, 
              ref_7.c0 as c15, 
              ref_7.c1 as c16
            from 
              jennifer_0 as ref_7
            where (((ref_7.c1 LIKE
-- 1891766632
 ref_7.c1) 
                  or (cast(null as DOUBLE) <
-- 878262431
 cast(null as DOUBLE))) 
                and (cast(null as TEXT) LIKE
-- 880289773
 (select student_id from students)
                    )) 
              and (ref_7.c4 is NULL)) as subq_2
        left join jennifer_0 as ref_8
        on (cast(null as DOUBLE) <>
-- 1068250649
 (select student_id from students)
              )
      inner join (select  
              ref_9.student_id as c0
            from 
              students as ref_9
            where EXISTS (
              select  
                  ref_9.student_id as c0, 
                  97 as c1, 
                  ref_10.student_id2 as c2, 
                  ref_10.student_id as c3, 
                  ref_9.student_id as c4, 
                  ref_10.student_id2 as c5, 
                  ref_10.student_id as c6, 
                  ref_10.student_id2 as c7, 
                  ref_9.student_id2 as c8, 
                  ref_10.student_id as c9, 
                  ref_9.student_id as c10, 
                  ref_10.student_id as c11, 
                  ref_10.student_id2 as c12, 
                  ref_10.student_id2 as c13, 
                  ref_9.student_id as c14
                from 
                  students as ref_10
                where ref_10.student_id ==
-- 693856841
 ref_9.student_id)) as subq_3
        inner join (select  
              ref_11.c3 as c0, 
              ref_12.c2 as c1, 
              ref_11.c2 as c2
            from 
              jennifer_0 as ref_11
                right join jennifer_0 as ref_12
                on ((select student_id from students)
                       LIKE
-- 792389733
 (select student_id from students)
                      )
            where ((select student_id from students)
                   LIKE
-- 1523958425
 ref_12.c1) 
              and ((ref_11.c2 is NULL) 
                or ((cast(null as DOUBLE) >
-- 851778017
 (select student_id from students)
                      ) 
                  or ((1<>1))))) as subq_4
        on (subq_3.c0 <>
-- 1068250649
 subq_3.c0)
      on (ref_8.c4 LIKE
-- 880289773
 case when subq_3.c0 <
-- 878262431
 subq_3.c0 then subq_3.c0 else subq_3.c0 end
            )
  where cast(nullif(subq_3.c0,
      subq_3.c0) as DOUBLE) MOD
-- 1566127179
 subq_3.c0
