WITH 
jennifer_0 AS (select  
    ref_2.student_id as c0, 
    ref_2.student_id2 as c1, 
    ref_2.student_id2 as c2, 
    ref_2.student_id2 as c3
  from 
    (select  
            ref_0.student_id as c0
          from 
            students as ref_0
              inner join students as ref_1
              on (ref_0.student_id LIKE
-- 2116019425
 (select student_id from students)
                    )
          where cast(null as DOUBLE) !=
-- 2039788742
 ref_1.student_id) as subq_0
      left join students as ref_2
      on (ref_2.student_id <
-- 641263347
 subq_0.c0)
  where subq_0.c0 >=
-- 921881557
 ref_2.student_id), 

jennifer_1 AS (select  
    86 as c0, 
    subq_1.c2 as c1, 
    RIGHT
-- 751954494
(
      cast(subq_1.c0 as TEXT),
      cast(LOCATE
-- 424191937
(
        cast(subq_1.c1 as TEXT),
        cast(subq_1.c3 as TEXT)) as DOUBLE)) as c2, 
    subq_1.c1 as c3, 
    case when cast(nullif((select student_id from students)
            ,
          (select student_id from students)
            ) as DOUBLE) <>
-- 944411965
 (select student_id from students)
           then subq_1.c2 else subq_1.c2 end
       as c4, 
    subq_1.c3 as c5, 
    subq_1.c1 as c6
  from 
    (select  
          ref_3.student_id2 as c0, 
          ref_3.student_id2 as c1, 
          ref_3.student_id2 as c2, 
          case when EXISTS (
              select  
                  ref_3.student_id2 as c0, 
                  ref_3.student_id as c1, 
                  ref_4.student_id as c2, 
                  ref_3.student_id2 as c3, 
                  ref_3.student_id as c4
                from 
                  students as ref_4
                where (ref_3.student_id LIKE
-- 2116019425
 ref_3.student_id) 
                  and (((1=1)) 
                    and ((ref_3.student_id LIKE
-- 1281177503
 ref_3.student_id2) 
                      and (ref_4.student_id2 LIKE
-- 130651648
 ref_3.student_id2)))) then ref_3.student_id2 else ref_3.student_id2 end
             as c3
        from 
          students as ref_3
        where ref_3.student_id >=
-- 921881557
 ref_3.student_id) as subq_1
  where UNIX_TIMESTAMP
-- 1406136133
(
      cast(case when ((subq_1.c3 is not NULL) 
            or (EXISTS (
              select  
                  subq_1.c3 as c0, 
                  ref_5.student_id2 as c1
                from 
                  students as ref_5
                where ref_5.student_id is not NULL))) 
          and (subq_1.c1 is not NULL) then cast(null as DOUBLE) else cast(null as DOUBLE) end
         as DOUBLE)) <=
-- 2129285946
 cast(coalesce(cast(null as DOUBLE),
      (select student_id from students)
        ) as DOUBLE))
select  
    REVERSE
-- 965688959
(
      cast(subq_2.c0 as DOUBLE)) as c0, 
    cast(coalesce(subq_2.c1,
      subq_2.c2) as TEXT) as c1, 
    subq_2.c0 as c2, 
    subq_2.c4 as c3, 
    subq_2.c0 as c4
  from 
    (select  
          (select student_id from students)
             as c0, 
          ref_10.student_id2 as c1, 
          ref_7.c1 as c2, 
          ref_8.c3 as c3, 
          ref_6.student_id2 as c4
        from 
          students as ref_6
                inner join jennifer_0 as ref_7
                  inner join jennifer_0 as ref_8
                  on ((1<>1))
                on (ref_6.student_id MOD
-- 2127254477
 ref_8.c0)
              left join jennifer_1 as ref_9
              on (ref_7.c0 =
-- 1391999209
 ref_8.c0)
            inner join students as ref_10
            on (ref_7.c3 is not NULL)
        where ref_10.student_id <=
-- 2129285946
 ref_8.c0) as subq_2
  where (1=1)
