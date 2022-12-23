WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c1 as c1, 
    cast(coalesce(subq_0.c0,
      subq_0.c2) as DOUBLE) as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c1 as c5, 
    subq_0.c2 as c6, 
    8 as c7, 
    subq_0.c1 as c8, 
    subq_0.c2 as c9, 
    subq_0.c2 as c10, 
    subq_0.c2 as c11
  from 
    (select  
          ref_0.student_id as c0, 
          81 as c1, 
          case when EXISTS (
              select  
                  30 as c0, 
                  ref_2.student_id2 as c1
                from 
                  students as ref_4
                where (ref_4.student_id <>
-- 200878597
 ref_4.student_id) 
                  or (((((((select student_id from students)
                                 !=
-- 1539335406
 ref_4.student_id) 
                            or (ref_1.student_id <=
-- 1926381144
 ref_2.student_id)) 
                          and (((1<>1)) 
                            or (ref_4.student_id ==
-- 1450123899
 ref_2.student_id))) 
                        or (EXISTS (
                          select  
                              ref_2.student_id as c0
                            from 
                              students as ref_5
                            where ref_0.student_id <=
-- 1926381144
 ref_1.student_id))) 
                      and ((ref_2.student_id2 LIKE
-- 1255277889
 ref_4.student_id) 
                        and (((ref_0.student_id >=
-- 750447047
 ref_0.student_id) 
                            and (cast(null as DOUBLE) !=
-- 1539335406
 ref_4.student_id)) 
                          and (ref_2.student_id is not NULL)))) 
                    and (ref_4.student_id !=
-- 1539335406
 ref_0.student_id))) then ref_1.student_id else ref_1.student_id end
             as c2
        from 
          students as ref_0
            left join students as ref_1
              inner join students as ref_2
              on (EXISTS (
                  select  
                      ref_3.student_id as c0, 
                      ref_1.student_id as c1, 
                      ref_3.student_id as c2, 
                      ref_3.student_id as c3, 
                      ref_3.student_id as c4, 
                      ref_1.student_id2 as c5, 
                      ref_3.student_id2 as c6
                    from 
                      students as ref_3
                    where ref_2.student_id <=
-- 1926381144
 ref_3.student_id))
            on (ref_2.student_id !=
-- 1539335406
 ref_2.student_id)
        where ref_0.student_id >
-- 1969847549
 ref_2.student_id) as subq_0
  where (((1<>1)) 
      or (subq_0.c0 !=
-- 1539335406
 case when (1<>1) then cast(coalesce(subq_0.c2,
            subq_0.c0) as DOUBLE) else cast(coalesce(subq_0.c2,
            subq_0.c0) as DOUBLE) end
          )) 
    or (subq_0.c1 is not NULL))
select  
    ref_16.student_id as c0, 
    subq_1.c2 as c1, 
    ref_16.student_id2 as c2, 
    subq_1.c2 as c3, 
    ref_16.student_id as c4, 
    46 as c5, 
    ref_11.c10 as c6, 
    ref_17.student_id2 as c7, 
    ref_14.student_id as c8, 
    ref_11.c9 as c9, 
    subq_2.c0 as c10, 
    ref_7.student_id2 as c11
  from 
    (select  
                ref_6.c11 as c0, 
                ref_6.c10 as c1, 
                ref_6.c8 as c2, 
                66 as c3
              from 
                jennifer_0 as ref_6
              where (select student_id from students)
                   <>
-- 200878597
 (select student_id from students)
                  ) as subq_1
          right join students as ref_7
          on (subq_1.c0 <>
-- 200878597
 subq_1.c1)
        inner join (select  
              (select student_id2 from students)
                 as c0, 
              ref_9.student_id as c1
            from 
              students as ref_8
                left join students as ref_9
                on ((select student_id2 from students)
                       LIKE
-- 1255277889
 ref_9.student_id)
            where (((cast(null as DOUBLE) >
-- 1969847549
 ref_9.student_id) 
                  or ((((1=1)) 
                      or ((ref_9.student_id is not NULL) 
                        or (EXISTS (
                          select  
                              ref_10.student_id2 as c0, 
                              ref_9.student_id2 as c1, 
                              ref_10.student_id2 as c2, 
                              (select student_id2 from students)
                                 as c3, 
                              45 as c4, 
                              ref_9.student_id as c5, 
                              ref_10.student_id as c6, 
                              15 as c7, 
                              ref_8.student_id as c8, 
                              ref_8.student_id2 as c9, 
                              ref_8.student_id2 as c10, 
                              ref_10.student_id as c11, 
                              ref_8.student_id2 as c12, 
                              ref_10.student_id2 as c13
                            from 
                              students as ref_10
                            where ref_8.student_id !=
-- 1539335406
 ref_10.student_id)))) 
                    or (ref_8.student_id is not NULL))) 
                and ((1=1))) 
              or ((ref_9.student_id >=
-- 750447047
 ref_8.student_id) 
                or ((1=1)))) as subq_2
        on (subq_1.c0 = subq_2.c1 )
      left join jennifer_0 as ref_11
              inner join students as ref_12
              on (EXISTS (
                  select  
                      ref_11.c11 as c0, 
                      ref_12.student_id as c1
                    from 
                      jennifer_0 as ref_13
                    where (1<>1)))
            right join students as ref_14
            on (ref_11.c10 ==
-- 1450123899
 ref_11.c4)
          inner join students as ref_15
          on (ref_15.student_id >
-- 1969847549
 ref_11.c2)
        inner join students as ref_16
          inner join students as ref_17
          on (ref_17.student_id !=
-- 1539335406
 ref_17.student_id)
        on (ref_16.student_id is NULL)
      on ((1=1))
  where ref_15.student_id2 is not NULL
