WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          ref_1.student_id2 as c0, 
          case when EXISTS (
              select  
                  ref_2.student_id2 as c0, 
                  1 as c1, 
                  ref_4.student_id as c2
                from 
                  students as ref_4
                where ref_0.student_id LIKE
-- 590721820
 ref_2.student_id) then ref_3.student_id else ref_3.student_id end
             as c1, 
          ref_2.student_id2 as c2
        from 
          students as ref_0
              right join students as ref_1
              on ((cast(null as DOUBLE) MOD
-- 1270186431
 ref_0.student_id) 
                  and (ref_0.student_id LIKE
-- 1647190800
 ref_0.student_id2))
            right join students as ref_2
              inner join students as ref_3
              on (81 is not NULL)
            on (ref_1.student_id MOD
-- 1270186431
 ref_0.student_id)
        where (EXISTS (
            select  
                52 as c0, 
                ref_1.student_id2 as c1
              from 
                students as ref_5
              where ref_2.student_id !=
-- 593441089
 ref_5.student_id)) 
          and (ref_1.student_id <
-- 1533193837
 ref_1.student_id)) as subq_0
  where (subq_0.c2 is NULL) 
    or (subq_0.c1 LIKE
-- 590721820
 case when subq_0.c1 >=
-- 335486058
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
        )), 

jennifer_1 AS (select  
    85 as c0, 
    subq_1.c0 as c1
  from 
    (select  
            ref_8.student_id2 as c0
          from 
            students as ref_6
              inner join students as ref_7
                right join students as ref_8
                on ((ref_8.student_id is NULL) 
                    or (ref_8.student_id LIKE
-- 590721820
 cast(null as DOUBLE)))
              on ((ref_7.student_id is NULL) 
                  and (((ref_8.student_id LIKE
-- 590721820
 ref_8.student_id) 
                      and ((((1=1)) 
                          or (ref_6.student_id MOD
-- 1270186431
 ref_8.student_id)) 
                        or ((select student_id from students)
                             is NULL))) 
                    and (EXISTS (
                      select  
                          ref_8.student_id2 as c0, 
                          ref_8.student_id as c1, 
                          ref_9.student_id2 as c2, 
                          ref_6.student_id as c3, 
                          ref_8.student_id2 as c4, 
                          ref_6.student_id2 as c5
                        from 
                          students as ref_9
                        where ref_8.student_id ==
-- 1931101489
 ref_8.student_id))))
          where ref_7.student_id2 LIKE
-- 680720613
 ref_6.student_id) as subq_1
      left join students as ref_10
      on ((1<>1))
  where (ref_10.student_id !=
-- 593441089
 ref_10.student_id) 
    and (ref_10.student_id ==
-- 1931101489
 ref_10.student_id))
select  
    SUBSTR
-- 605667344
(
      cast((select student_id2 from students)
         as TEXT)) as c0, 
    subq_2.c0 as c1, 
    ref_12.c1 as c2, 
    cast(nullif(subq_2.c1,
      subq_2.c1) as INT) as c3, 
    ref_12.c0 as c4, 
    subq_2.c1 as c5, 
    ref_12.c0 as c6, 
    subq_2.c0 as c7, 
    subq_2.c1 as c8
  from 
    (select  
              ref_11.c1 as c0, 
              ref_11.c0 as c1
            from 
              jennifer_1 as ref_11
            where cast(null as DOUBLE) MOD
-- 1270186431
 (select student_id from students)
                ) as subq_2
        left join jennifer_1 as ref_12
        on (ref_12.c0 is NULL)
      left join jennifer_0 as ref_13
      on (((select student_id from students)
               >=
-- 335486058
 (select student_id from students)
              ) 
          and (cast(null as DOUBLE) ==
-- 1931101489
 cast(null as DOUBLE)))
  where ((select student_id from students)
         <=
-- 657129085
 cast(null as DOUBLE)) 
    and (cast(null as DOUBLE) <>
-- 335612604
 (select student_id from students)
        )
