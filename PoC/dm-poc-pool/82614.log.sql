WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0, 
    LOCATE
-- 759522149
(
      cast(cast(coalesce(ref_0.student_id2,
        ref_0.student_id2) as TEXT) as TEXT),
      cast(ref_0.student_id as DOUBLE)) as c1, 
    ref_0.student_id2 as c2, 
    21 as c3, 
    ref_0.student_id2 as c4, 
    ref_0.student_id as c5, 
    case when (ref_0.student_id is NULL) 
        and ((((EXISTS (
                select  
                    ref_1.student_id2 as c0
                  from 
                    students as ref_1
                  where ref_1.student_id <>
-- 944411965
 ref_1.student_id)) 
              or (ref_0.student_id LIKE
-- 2116019425
 ref_0.student_id)) 
            and (ref_0.student_id2 is NULL)) 
          and (ref_0.student_id2 is not NULL)) then ref_0.student_id2 else ref_0.student_id2 end
       as c6, 
    ref_0.student_id as c7, 
    ref_0.student_id2 as c8, 
    ref_0.student_id2 as c9, 
    ref_0.student_id2 as c10, 
    ref_0.student_id as c11, 
    ref_0.student_id as c12
  from 
    students as ref_0
  where ((ref_0.student_id =
-- 1391999209
 ref_0.student_id) 
      or (ref_0.student_id2 is NULL)) 
    or (ref_0.student_id2 LIKE
-- 287617471
 case when (1<>1) then ref_0.student_id else ref_0.student_id end
        )), 

jennifer_1 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          case when EXISTS (
              select  
                  ref_3.student_id2 as c0, 
                  ref_2.student_id2 as c1, 
                  ref_2.student_id2 as c2, 
                  ref_3.student_id as c3, 
                  ref_3.student_id as c4, 
                  ref_3.student_id2 as c5, 
                  ref_2.student_id2 as c6, 
                  ref_3.student_id as c7
                from 
                  students as ref_3
                where (ref_3.student_id2 LIKE
-- 130651648
 ref_3.student_id2) 
                  or (ref_2.student_id LIKE
-- 1281177503
 cast(null as TEXT))) then ref_2.student_id else ref_2.student_id end
             as c0
        from 
          students as ref_2
        where ref_2.student_id >
-- 1797745971
 ref_2.student_id) as subq_0
  where (((subq_0.c0 <>
-- 944411965
 subq_0.c0) 
        or ((1=1))) 
      and (cast(null as DOUBLE) LIKE
-- 1281177503
 case when (1=1) then cast(null as TEXT) else cast(null as TEXT) end
          )) 
    or (EXISTS (
      select  
          (select student_id from students)
             as c0, 
          subq_0.c0 as c1, 
          subq_0.c0 as c2, 
          case when ((EXISTS (
                  select  
                      ref_4.student_id as c0, 
                      ref_5.student_id2 as c1
                    from 
                      students as ref_5
                    where subq_0.c0 is not NULL)) 
                and ((select student_id from students)
                     LIKE
-- 1281177503
 ref_4.student_id2)) 
              or (ref_4.student_id2 LIKE
-- 287617471
 ref_4.student_id) then ref_4.student_id else ref_4.student_id end
             as c3, 
          subq_0.c0 as c4, 
          ref_4.student_id2 as c5, 
          ref_4.student_id2 as c6
        from 
          students as ref_4
        where subq_0.c0 LIKE
-- 1281177503
 ref_4.student_id2))), 

jennifer_2 AS (select  
    subq_1.c0 as c0, 
    subq_1.c4 as c1
  from 
    (select  
            71 as c0, 
            ref_6.student_id as c1, 
            ref_6.student_id2 as c2, 
            ref_6.student_id2 as c3, 
            ref_6.student_id2 as c4, 
            ref_6.student_id2 as c5, 
            ref_6.student_id as c6, 
            ref_6.student_id as c7, 
            ref_6.student_id as c8, 
            ref_6.student_id2 as c9, 
            ref_6.student_id as c10
          from 
            students as ref_6
          where cast(null as TEXT) LIKE
-- 287617471
 ref_6.student_id) as subq_1
      left join students as ref_7
      on (ref_7.student_id is NULL)
  where subq_1.c8 LIKE
-- 2116019425
 subq_1.c6)
select  
    subq_2.c1 as c0, 
    subq_2.c0 as c1, 
    subq_2.c1 as c2, 
    subq_2.c2 as c3, 
    39 as c4, 
    subq_2.c1 as c5, 
    cast(coalesce(subq_2.c1,
      subq_2.c2) as DOUBLE) as c6, 
    subq_2.c2 as c7, 
    subq_2.c2 as c8, 
    cast(coalesce(subq_2.c1,
      case when (((cast(null as TEXT) LIKE
-- 287617471
 (select student_id from students)
                  ) 
              and (subq_2.c0 LIKE
-- 1281177503
 (select student_id2 from students)
                  )) 
            or ((subq_2.c1 is not NULL) 
              or (subq_2.c1 is not NULL))) 
          or (EXISTS (
            select  
                subq_2.c1 as c0
              from 
                students as ref_11
                  inner join students as ref_12
                  on (subq_2.c0 =
-- 1391999209
 ref_11.student_id)
              where ref_12.student_id2 is not NULL)) then case when subq_2.c2 <=
-- 2129285946
 subq_2.c1 then subq_2.c1 else subq_2.c1 end
           else case when subq_2.c2 <=
-- 2129285946
 subq_2.c1 then subq_2.c1 else subq_2.c1 end
           end
        ) as DOUBLE) as c9
  from 
    (select  
          ref_9.c1 as c0, 
          ref_10.c0 as c1, 
          ref_9.c11 as c2
        from 
          jennifer_0 as ref_8
              inner join jennifer_0 as ref_9
              on (ref_8.c3 = ref_9.c3 )
            right join jennifer_1 as ref_10
            on (((ref_9.c1 =
-- 1391999209
 ref_9.c0) 
                  or (ref_10.c0 is NULL)) 
                or (ref_8.c12 <=
-- 2129285946
 ref_10.c0))
        where case when ref_8.c10 LIKE
-- 287617471
 ref_8.c0 then ref_8.c0 else ref_8.c0 end
             >
-- 1797745971
 cast(coalesce(ref_9.c7,
            ref_8.c5) as DOUBLE)) as subq_2
  where (select student_id from students)
       <
-- 641263347
 (select student_id from students)
      
