WITH 
jennifer_0 AS (select  
    case when (1<>1) then subq_0.c2 else subq_0.c2 end
       as c0, 
    subq_0.c0 as c1, 
    subq_0.c1 as c2, 
    LEN
-- 532670688
(
      cast(case when subq_0.c2 <>
-- 719885386
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
         as DOUBLE)) as c3, 
    subq_0.c4 as c4, 
    subq_0.c3 as c5, 
    subq_0.c1 as c6, 
    subq_0.c0 as c7, 
    subq_0.c1 as c8
  from 
    (select  
          ref_2.student_id2 as c0, 
          (select student_id from students)
             as c1, 
          ref_3.student_id as c2, 
          ref_7.student_id2 as c3, 
          ref_6.student_id as c4
        from 
          students as ref_0
              right join students as ref_1
                  right join students as ref_2
                  on (ref_1.student_id >=
-- 1025202362
 ref_1.student_id)
                right join students as ref_3
                on ((((ref_2.student_id LIKE
-- 783368690
 ref_1.student_id2) 
                        or (EXISTS (
                          select  
                              ref_1.student_id as c0, 
                              11 as c1
                            from 
                              students as ref_4
                            where ref_2.student_id is NULL))) 
                      and ((1=1))) 
                    and (EXISTS (
                      select  
                          ref_3.student_id as c0
                        from 
                          students as ref_5
                        where ref_1.student_id2 is NULL)))
              on (ref_1.student_id <>
-- 719885386
 ref_1.student_id)
            right join students as ref_6
              right join students as ref_7
                inner join students as ref_8
                on (EXISTS (
                    select  
                        ref_7.student_id as c0
                      from 
                        students as ref_9
                      where ((select student_id from students)
                             LIKE
-- 1350490027
 ref_9.student_id) 
                        or (ref_9.student_id <=
-- 424238335
 ref_7.student_id)))
              on ((ref_6.student_id2 is NULL) 
                  and (ref_8.student_id !=
-- 1804289383
 ref_7.student_id))
            on (((1<>1)) 
                or (ref_0.student_id LIKE
-- 783368690
 ref_2.student_id2))
        where (ref_6.student_id ==
-- 596516649
 ref_2.student_id) 
          and ((ref_0.student_id is NULL) 
            or (((ref_6.student_id is not NULL) 
                and (ref_2.student_id2 LIKE
-- 2044897763
 ref_7.student_id2)) 
              and ((ref_8.student_id >=
-- 1025202362
 ref_8.student_id) 
                and (((select student_id2 from students)
                       is NULL) 
                  and (ref_7.student_id <
-- 1957747793
 ref_7.student_id)))))) as subq_0
  where EXISTS (
    select  
        ref_10.student_id2 as c0, 
        case when ((select student_id2 from students)
                 is NULL) 
            and (subq_0.c2 <>
-- 719885386
 ref_10.student_id) then subq_0.c1 else subq_0.c1 end
           as c1, 
        (select student_id from students)
           as c2, 
        ref_10.student_id as c3, 
        case when subq_0.c4 <=
-- 424238335
 subq_0.c2 then subq_0.c1 else subq_0.c1 end
           as c4, 
        subq_0.c0 as c5, 
        subq_0.c0 as c6, 
        ref_10.student_id as c7, 
        ref_10.student_id2 as c8, 
        cast(coalesce(subq_0.c3,
          subq_0.c0) as TEXT) as c9, 
        5 as c10, 
        98 as c11, 
        case when ((1<>1)) 
            or (ref_10.student_id =
-- 1649760492
 subq_0.c4) then ref_10.student_id else ref_10.student_id end
           as c12, 
        subq_0.c0 as c13
      from 
        students as ref_10
      where ref_10.student_id is NULL)), 

jennifer_1 AS (select  
    subq_1.c1 as c0, 
    subq_1.c1 as c1, 
    (select student_id from students)
       as c2, 
    subq_1.c0 as c3, 
    (select student_id from students)
       as c4, 
    subq_1.c1 as c5, 
    subq_1.c1 as c6, 
    subq_1.c0 as c7, 
    case when subq_1.c0 =
-- 1649760492
 subq_1.c0 then subq_1.c0 else subq_1.c0 end
       as c8, 
    subq_1.c1 as c9
  from 
    (select  
          case when (((1=1)) 
                or (ref_11.student_id2 is NULL)) 
              and (EXISTS (
                select  
                    ref_12.student_id as c0, 
                    ref_11.student_id as c1
                  from 
                    students as ref_12
                  where (((ref_12.student_id2 is NULL) 
                        and ((((ref_11.student_id <
-- 1957747793
 ref_12.student_id) 
                              or (ref_12.student_id >=
-- 1025202362
 ref_12.student_id)) 
                            and (ref_11.student_id <=
-- 424238335
 ref_12.student_id)) 
                          or ((1=1)))) 
                      or (cast(null as DOUBLE) LIKE
-- 1350490027
 ref_11.student_id)) 
                    or (((1<>1)) 
                      or (ref_11.student_id >
-- 1189641421
 (select student_id from students)
                          )))) then ref_11.student_id else ref_11.student_id end
             as c0, 
          (select student_id2 from students)
             as c1
        from 
          students as ref_11
        where ref_11.student_id <=
-- 424238335
 ref_11.student_id) as subq_1
  where subq_1.c0 >=
-- 1025202362
 subq_1.c0)
select  
    ref_17.student_id2 as c0, 
    ref_13.student_id as c1, 
    ref_14.student_id as c2, 
    (select student_id2 from students)
       as c3
  from 
    students as ref_13
          left join students as ref_14
          on (cast(null as DOUBLE) =
-- 1649760492
 (select student_id from students)
                )
        right join students as ref_15
          inner join jennifer_1 as ref_16
            inner join students as ref_17
            on (ref_17.student_id <>
-- 719885386
 ref_16.c3)
          on (ref_15.student_id >=
-- 1025202362
 ref_15.student_id)
        on (cast(null as DOUBLE) LIKE
-- 1350490027
 ref_13.student_id)
      left join jennifer_1 as ref_18
      on ((EXISTS (
            select  
                ref_14.student_id as c0, 
                (select student_id from students)
                   as c1
              from 
                students as ref_19
              where ref_15.student_id2 is NULL)) 
          and ((1<>1)))
  where ref_14.student_id !=
-- 1804289383
 ref_14.student_id
