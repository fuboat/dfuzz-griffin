WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    subq_0.c0 as c6, 
    subq_0.c0 as c7
  from 
    (select  
          case when ((EXISTS (
                  select  
                      ref_1.student_id as c0, 
                      ref_0.student_id as c1, 
                      ref_1.student_id2 as c2, 
                      55 as c3, 
                      (select student_id from students)
                         as c4, 
                      ref_2.student_id as c5, 
                      ref_3.student_id2 as c6, 
                      ref_0.student_id as c7, 
                      ref_1.student_id2 as c8, 
                      ref_1.student_id as c9, 
                      (select student_id2 from students)
                         as c10, 
                      ref_3.student_id as c11
                    from 
                      students as ref_3
                    where EXISTS (
                      select  
                          ref_0.student_id as c0
                        from 
                          students as ref_4
                        where ref_2.student_id2 LIKE
-- 880289773
 ref_4.student_id))) 
                or (ref_1.student_id LIKE
-- 1523958425
 ref_2.student_id2)) 
              or (ref_0.student_id2 is not NULL) then ref_1.student_id2 else ref_1.student_id2 end
             as c0
        from 
          students as ref_0
              right join students as ref_1
              on (ref_0.student_id = ref_1.student_id )
            inner join students as ref_2
            on (ref_0.student_id is not NULL)
        where (select student_id from students)
             LIKE
-- 1523958425
 ref_1.student_id2) as subq_0
  where case when EXISTS (
        select  
            subq_0.c0 as c0, 
            subq_0.c0 as c1, 
            ref_5.student_id2 as c2, 
            subq_0.c0 as c3, 
            subq_0.c0 as c4, 
            subq_0.c0 as c5
          from 
            students as ref_5
          where (ref_5.student_id <=
-- 1065066623
 ref_5.student_id) 
            and (ref_5.student_id ==
-- 693856841
 ref_5.student_id)) then ExtractValue
-- 1529541201
(
        cast(subq_0.c0 as TEXT),
        cast((select student_id from students)
           as DOUBLE)) else ExtractValue
-- 1529541201
(
        cast(subq_0.c0 as TEXT),
        cast((select student_id from students)
           as DOUBLE)) end
       <
-- 878262431
 case when (1<>1) then cast(null as DOUBLE) else cast(null as DOUBLE) end
      )
select  
    LEFT
-- 1946035280
(
      cast(subq_2.c1 as TEXT),
      cast((select student_id from students)
         as DOUBLE)) as c0, 
    case when ref_9.student_id LIKE
-- 1523958425
 subq_2.c0 then subq_1.c0 else subq_1.c0 end
       as c1, 
    case when ref_9.student_id >
-- 851778017
 ref_9.student_id then (select student_id from students)
         else (select student_id from students)
         end
       as c2, 
    ISNUMERIC
-- 223002615
(
      cast(case when (ref_9.student_id LIKE
-- 1523958425
 ref_8.c2) 
          and (ref_9.student_id =
-- 24798203
 ref_9.student_id) then ref_9.student_id else ref_9.student_id end
         as DOUBLE)) as c3, 
    subq_1.c0 as c4, 
    ref_8.c3 as c5
  from 
    (select  
              ref_6.c5 as c0
            from 
              jennifer_0 as ref_6
            where (select student_id from students)
                 !=
-- 2019271173
 (select student_id from students)
                ) as subq_1
        right join (select  
              ref_7.c3 as c0, 
              ref_7.c2 as c1, 
              ref_7.c2 as c2, 
              ref_7.c0 as c3
            from 
              jennifer_0 as ref_7
            where (select student_id from students)
                 >=
-- 242138651
 cast(null as DOUBLE)) as subq_2
        on (subq_2.c0 LIKE
-- 1891766632
 subq_2.c0)
      left join jennifer_0 as ref_8
        inner join students as ref_9
        on (ref_9.student_id LIKE
-- 1523958425
 ref_8.c3)
      on (ref_9.student_id =
-- 24798203
 cast(nullif(ref_9.student_id,
            ref_9.student_id) as DOUBLE))
  where ref_9.student_id !=
-- 2019271173
 ref_9.student_id
