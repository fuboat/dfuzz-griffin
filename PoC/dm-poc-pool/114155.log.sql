WITH 
jennifer_0 AS (select  
    subq_0.c16 as c0, 
    subq_0.c16 as c1, 
    subq_0.c15 as c2, 
    subq_0.c10 as c3, 
    subq_0.c8 as c4, 
    subq_0.c0 as c5
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id as c2, 
          17 as c3, 
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_0.student_id as c1, 
                  ref_0.student_id as c2, 
                  ref_0.student_id as c3, 
                  ref_0.student_id as c4, 
                  ref_1.student_id as c5, 
                  ref_0.student_id2 as c6, 
                  20 as c7, 
                  ref_0.student_id as c8, 
                  ref_0.student_id as c9, 
                  ref_0.student_id as c10, 
                  ref_1.student_id as c11, 
                  ref_1.student_id2 as c12, 
                  ref_0.student_id as c13, 
                  ref_1.student_id2 as c14, 
                  ref_0.student_id as c15, 
                  ref_0.student_id as c16, 
                  ref_1.student_id as c17
                from 
                  students as ref_1
                where ref_0.student_id LIKE
-- 1647190800
 ref_0.student_id2) then ref_0.student_id else ref_0.student_id end
             as c4, 
          ref_0.student_id2 as c5, 
          case when (1<>1) then ref_0.student_id2 else ref_0.student_id2 end
             as c6, 
          ref_0.student_id as c7, 
          case when ref_0.student_id <
-- 1533193837
 ref_0.student_id then ref_0.student_id2 else ref_0.student_id2 end
             as c8, 
          ref_0.student_id as c9, 
          (select student_id from students)
             as c10, 
          ref_0.student_id2 as c11, 
          ref_0.student_id2 as c12, 
          ref_0.student_id as c13, 
          ref_0.student_id2 as c14, 
          ref_0.student_id as c15, 
          ref_0.student_id as c16
        from 
          students as ref_0
        where (ref_0.student_id <>
-- 335612604
 ref_0.student_id) 
          or ((cast(null as DOUBLE) !=
-- 593441089
 ref_0.student_id) 
            and (EXISTS (
              select  
                  ref_2.student_id2 as c0, 
                  ref_0.student_id2 as c1, 
                  ref_0.student_id as c2, 
                  ref_0.student_id2 as c3, 
                  ref_0.student_id2 as c4
                from 
                  students as ref_2
                where ((((1<>1)) 
                      or (EXISTS (
                        select  
                            ref_2.student_id2 as c0
                          from 
                            students as ref_3
                          where (ref_2.student_id !=
-- 593441089
 ref_2.student_id) 
                            or (EXISTS (
                              select  
                                  ref_3.student_id2 as c0, 
                                  ref_4.student_id as c1, 
                                  ref_0.student_id as c2, 
                                  ref_3.student_id as c3, 
                                  ref_4.student_id as c4
                                from 
                                  students as ref_4
                                where (ref_3.student_id MOD
-- 1270186431
 (select student_id from students)
                                      ) 
                                  and (ref_0.student_id MOD
-- 1270186431
 ref_4.student_id)))))) 
                    or (ref_2.student_id ==
-- 1931101489
 ref_0.student_id)) 
                  and ((1<>1)))))) as subq_0
  where subq_0.c9 <
-- 1533193837
 cast(nullif(subq_0.c4,
      subq_0.c9) as DOUBLE)), 

jennifer_1 AS (select  
    ref_5.student_id as c0, 
    ref_5.student_id2 as c1, 
    ref_5.student_id as c2, 
    ref_5.student_id as c3
  from 
    students as ref_5
  where (REGEXP_INSTR
-- 2110750073
(
        cast(ref_5.student_id2 as TEXT),
        cast(ref_5.student_id2 as TEXT)) <
-- 1533193837
 ref_5.student_id) 
    and (ref_5.student_id LIKE
-- 590721820
 ref_5.student_id)), 

jennifer_2 AS (select  
    subq_1.c0 as c0, 
    subq_1.c2 as c1, 
    subq_1.c2 as c2, 
    subq_1.c2 as c3
  from 
    (select  
          ref_6.student_id2 as c0, 
          ref_6.student_id2 as c1, 
          ref_6.student_id as c2, 
          ref_6.student_id as c3, 
          ref_6.student_id2 as c4, 
          ref_6.student_id2 as c5
        from 
          students as ref_6
        where ((1<>1)) 
          or (ref_6.student_id2 is NULL)) as subq_1
  where ((subq_1.c1 LIKE
-- 1916928191
 subq_1.c5) 
      or (case when ((((1<>1)) 
                and (subq_1.c3 >
-- 928096382
 subq_1.c2)) 
              and (subq_1.c3 MOD
-- 1270186431
 subq_1.c3)) 
            and ((1=1)) then subq_1.c3 else subq_1.c3 end
           <=
-- 657129085
 subq_1.c2)) 
    and (subq_1.c4 LIKE
-- 680720613
 (select student_id from students)
        ))
select  
    ref_7.c1 as c0, 
    subq_3.c2 as c1, 
    (select student_id2 from students)
       as c2
  from 
    jennifer_1 as ref_7
          left join students as ref_8
          on ((1=1))
        left join (select  
              ref_9.student_id as c0, 
              43 as c1, 
              ref_9.student_id as c2, 
              ref_9.student_id2 as c3
            from 
              students as ref_9
            where ref_9.student_id2 is NULL) as subq_2
        on (ref_8.student_id = subq_2.c0 )
      right join (select  
            ref_12.student_id2 as c0, 
            ref_10.student_id2 as c1, 
            ref_12.student_id2 as c2
          from 
            students as ref_10
                inner join jennifer_1 as ref_11
                on (ref_10.student_id = ref_11.c0 )
              inner join students as ref_12
                inner join jennifer_0 as ref_13
                on (ref_13.c1 MOD
-- 1270186431
 ref_13.c0)
              on (((select student_id from students)
                       is not NULL) 
                  and (((ref_12.student_id <>
-- 335612604
 ref_10.student_id) 
                      and (ref_11.c2 <
-- 1533193837
 ref_11.c2)) 
                    and (EXISTS (
                      select  
                          ref_14.student_id as c0, 
                          ref_13.c0 as c1, 
                          ref_12.student_id2 as c2, 
                          ref_12.student_id as c3, 
                          ref_11.c0 as c4, 
                          ref_13.c0 as c5, 
                          ref_13.c5 as c6
                        from 
                          students as ref_14
                        where ref_11.c2 =
-- 965234660
 ref_11.c0))))
          where ref_11.c2 =
-- 965234660
 cast(null as DOUBLE)) as subq_3
      on (ref_8.student_id MOD
-- 1270186431
 ref_7.c0)
  where case when ref_7.c2 MOD
-- 1270186431
 ref_7.c3 then ref_7.c3 else ref_7.c3 end
       ==
-- 1931101489
 cast(coalesce(ref_7.c3,
      ref_8.student_id) as DOUBLE)
