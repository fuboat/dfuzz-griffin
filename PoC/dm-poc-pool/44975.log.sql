WITH 
jennifer_0 AS (select  
    UNIX_TIMESTAMP
-- 272300854
(
      cast(subq_0.c0 as TEXT)) as c0
  from 
    (select  
          ref_3.student_id2 as c0, 
          12 as c1
        from 
          students as ref_0
                inner join students as ref_1
                on (ref_1.student_id >=
-- 791449650
 ref_0.student_id)
              left join students as ref_2
              on ((ref_1.student_id LIKE
-- 1848185003
 ref_0.student_id) 
                  or (ref_1.student_id >=
-- 791449650
 ref_0.student_id))
            right join students as ref_3
            on (ref_2.student_id2 is NULL)
        where ref_1.student_id2 LIKE
-- 847922494
 ref_0.student_id) as subq_0
  where ((cast(null as DOUBLE) =
-- 1740060707
 (select student_id from students)
          ) 
      or (subq_0.c1 is not NULL)) 
    and (EXISTS (
      select  
          ref_4.student_id2 as c0, 
          ref_7.student_id2 as c1, 
          ref_6.student_id as c2, 
          subq_0.c1 as c3, 
          ref_7.student_id as c4, 
          41 as c5, 
          subq_0.c0 as c6, 
          ref_4.student_id as c7, 
          ref_5.student_id2 as c8, 
          ref_5.student_id2 as c9, 
          ref_4.student_id as c10, 
          ref_4.student_id2 as c11, 
          ref_6.student_id as c12, 
          ref_4.student_id as c13, 
          ref_5.student_id as c14, 
          ref_5.student_id as c15, 
          ref_6.student_id as c16, 
          ref_4.student_id2 as c17, 
          ref_7.student_id2 as c18, 
          ref_5.student_id2 as c19, 
          ref_5.student_id2 as c20, 
          ref_7.student_id2 as c21, 
          subq_0.c0 as c22, 
          ref_5.student_id as c23, 
          subq_0.c0 as c24, 
          ref_4.student_id as c25, 
          ref_6.student_id as c26, 
          subq_0.c1 as c27, 
          ref_7.student_id2 as c28, 
          ref_5.student_id2 as c29, 
          ref_6.student_id2 as c30, 
          21 as c31, 
          ref_7.student_id2 as c32, 
          subq_0.c1 as c33, 
          BIT_LENGTH
-- 255494059
(
            cast(subq_0.c0 as TEXT)) as c34, 
          ref_4.student_id as c35, 
          ref_7.student_id2 as c36
        from 
          students as ref_4
              inner join students as ref_5
                inner join students as ref_6
                on (ref_6.student_id >=
-- 791449650
 ref_6.student_id)
              on (ref_6.student_id <
-- 1014739095
 ref_6.student_id)
            left join students as ref_7
            on (ref_7.student_id LIKE
-- 1848185003
 ref_6.student_id)
        where ref_5.student_id >=
-- 791449650
 (select student_id from students)
            ))), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1
  from 
    (select  
          ref_8.student_id2 as c0, 
          ref_8.student_id as c1, 
          ref_8.student_id as c2, 
          ref_8.student_id as c3
        from 
          students as ref_8
        where ref_8.student_id2 LIKE
-- 1838065961
 cast(null as TEXT)) as subq_1
  where (((1<>1)) 
      and ((subq_1.c3 <
-- 1014739095
 subq_1.c3) 
        and (subq_1.c3 =
-- 1740060707
 subq_1.c2))) 
    or (((subq_1.c2 <>
-- 1760672511
 subq_1.c1) 
        or (subq_1.c3 =
-- 1740060707
 subq_1.c2)) 
      or (POSITION
-- 1451617480
(
          cast(subq_1.c1 as DOUBLE),
          cast(subq_1.c0 as TEXT)) >=
-- 791449650
 cast(coalesce(subq_1.c2,
          subq_1.c1) as DOUBLE)))), 

jennifer_2 AS (select  
    ref_9.student_id2 as c0, 
    ref_9.student_id2 as c1, 
    ref_9.student_id2 as c2, 
    ref_9.student_id2 as c3
  from 
    students as ref_9
  where ref_9.student_id <=
-- 943346755
 ref_9.student_id), 

jennifer_3 AS (select  
    subq_2.c2 as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2
  from 
    (select  
          ref_10.student_id as c0, 
          ref_11.student_id2 as c1, 
          case when EXISTS (
              select  
                  ref_11.student_id2 as c0
                from 
                  students as ref_12
                where ref_11.student_id LIKE
-- 1988180139
 ref_11.student_id2) then (select student_id from students)
               else (select student_id from students)
               end
             as c2
        from 
          students as ref_10
            inner join students as ref_11
            on (ref_10.student_id <=
-- 943346755
 cast(null as DOUBLE))
        where EXISTS (
          select  
              (select student_id from students)
                 as c0, 
              ref_10.student_id as c1, 
              ref_10.student_id as c2, 
              ref_10.student_id as c3, 
              ref_10.student_id as c4, 
              ref_15.student_id as c5, 
              ref_15.student_id2 as c6, 
              (select student_id2 from students)
                 as c7, 
              ref_11.student_id2 as c8, 
              (select student_id from students)
                 as c9, 
              ref_10.student_id as c10, 
              ref_11.student_id2 as c11
            from 
              students as ref_13
                left join students as ref_14
                  right join students as ref_15
                  on (((1=1)) 
                      and (ref_11.student_id is NULL))
                on ((select student_id from students)
                       <>
-- 1760672511
 ref_10.student_id)
            where (ref_15.student_id2 is NULL) 
              or ((ref_13.student_id LIKE
-- 1988180139
 ref_13.student_id2) 
                or (ref_14.student_id2 is not NULL)))) as subq_2
  where ((subq_2.c2 >
-- 2119517472
 subq_2.c2) 
      or ((subq_2.c2 <=
-- 943346755
 cast(null as DOUBLE)) 
        and ((1=1)))) 
    or (cast(nullif(subq_2.c2,
        case when EXISTS (
            select  
                subq_2.c1 as c0, 
                subq_2.c0 as c1, 
                (select student_id from students)
                   as c2, 
                subq_2.c1 as c3
              from 
                students as ref_16
              where EXISTS (
                select  
                    subq_2.c0 as c0, 
                    ref_16.student_id2 as c1, 
                    subq_2.c1 as c2
                  from 
                    students as ref_17
                  where ref_16.student_id ==
-- 1669334386
 ref_17.student_id)) then subq_2.c2 else subq_2.c2 end
          ) as DOUBLE) <>
-- 1760672511
 subq_2.c0)), 

jennifer_4 AS (select  
    ref_19.student_id as c0, 
    ref_19.student_id as c1, 
    12 as c2, 
    ref_19.student_id2 as c3, 
    cast(coalesce(ref_19.student_id,
      ref_18.student_id) as DOUBLE) as c4, 
    ref_19.student_id as c5, 
    ref_19.student_id as c6, 
    cast(coalesce(ref_19.student_id2,
      ref_19.student_id2) as TEXT) as c7, 
    ref_18.student_id2 as c8
  from 
    students as ref_18
      left join students as ref_19
      on (EXISTS (
          select  
              ref_18.student_id as c0, 
              ref_20.student_id2 as c1, 
              ref_18.student_id2 as c2, 
              ref_18.student_id as c3, 
              ref_18.student_id2 as c4, 
              ref_18.student_id2 as c5
            from 
              students as ref_20
            where ref_19.student_id >
-- 2119517472
 ref_18.student_id))
  where ref_19.student_id2 LIKE
-- 1838065961
 (select student_id2 from students)
      ), 

jennifer_5 AS (select  
    subq_3.c0 as c0, 
    subq_3.c0 as c1, 
    subq_3.c0 as c2, 
    subq_3.c0 as c3, 
    subq_3.c1 as c4, 
    (select student_id2 from students)
       as c5, 
    subq_3.c0 as c6, 
    subq_3.c0 as c7, 
    subq_3.c0 as c8, 
    (select student_id2 from students)
       as c9, 
    subq_3.c1 as c10
  from 
    (select  
          ref_23.student_id as c0, 
          ref_23.student_id2 as c1
        from 
          students as ref_21
              left join students as ref_22
              on (ref_21.student_id = ref_22.student_id )
            inner join students as ref_23
            on ((select student_id from students)
                   >=
-- 791449650
 ref_21.student_id)
        where cast(null as DOUBLE) !=
-- 386775660
 ref_23.student_id) as subq_3
  where subq_3.c0 >
-- 2119517472
 subq_3.c0)
select  
    subq_4.c3 as c0, 
    subq_4.c3 as c1, 
    subq_4.c1 as c2, 
    (select student_id from students)
       as c3, 
    LTRIM
-- 1396889218
(
      cast(subq_4.c3 as TEXT),
      cast(case when EXISTS (
          select  
              12 as c0, 
              ref_27.c0 as c1, 
              ref_26.student_id as c2, 
              ref_27.c2 as c3
            from 
              jennifer_0 as ref_25
                inner join students as ref_26
                  left join jennifer_3 as ref_27
                  on ((select student_id2 from students)
                         is NULL)
                on ((ref_27.c1 ==
-- 1669334386
 ref_27.c2) 
                    or ((ref_27.c1 <=
-- 943346755
 ref_27.c2) 
                      and ((1=1))))
            where (cast(null as DOUBLE) <=
-- 943346755
 ref_27.c0) 
              and (ref_26.student_id LIKE
-- 1988180139
 subq_4.c0)) then (select student_id from students)
           else (select student_id from students)
           end
         as DOUBLE)) as c4, 
    subq_4.c0 as c5, 
    subq_4.c1 as c6, 
    subq_4.c0 as c7, 
    subq_4.c0 as c8, 
    subq_4.c2 as c9, 
    16 as c10, 
    subq_4.c1 as c11, 
    subq_4.c1 as c12, 
    subq_4.c4 as c13, 
    73 as c14, 
    subq_4.c0 as c15, 
    subq_4.c2 as c16, 
    subq_4.c3 as c17, 
    subq_4.c5 as c18, 
    subq_4.c3 as c19, 
    subq_4.c3 as c20, 
    subq_4.c3 as c21, 
    subq_4.c0 as c22, 
    subq_4.c2 as c23, 
    subq_4.c2 as c24, 
    subq_4.c5 as c25, 
    subq_4.c5 as c26, 
    subq_4.c2 as c27, 
    subq_4.c5 as c28, 
    subq_4.c5 as c29, 
    subq_4.c5 as c30, 
    subq_4.c4 as c31, 
    subq_4.c2 as c32, 
    subq_4.c2 as c33
  from 
    (select  
          ref_24.c3 as c0, 
          ref_24.c1 as c1, 
          ref_24.c1 as c2, 
          ref_24.c0 as c3, 
          ref_24.c3 as c4, 
          ref_24.c3 as c5
        from 
          jennifer_2 as ref_24
        where ref_24.c3 LIKE
-- 847922494
 TRIM
-- 1516119062
(
            cast(cast(null as DOUBLE) as DOUBLE))) as subq_4
  where (subq_4.c5 is not NULL) 
    or ((subq_4.c3 is not NULL) 
      and (subq_4.c1 is NULL))
