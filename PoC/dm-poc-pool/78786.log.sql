WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    case when (subq_0.c0 is not NULL) 
        or (subq_0.c7 <
-- 243444543
 case when EXISTS (
              select  
                  ref_2.student_id as c0, 
                  ref_2.student_id2 as c1, 
                  ref_2.student_id as c2, 
                  subq_0.c7 as c3, 
                  ref_2.student_id2 as c4
                from 
                  students as ref_2
                where (1<>1)) then subq_0.c0 else subq_0.c0 end
            ) then subq_0.c3 else subq_0.c3 end
       as c1, 
    subq_0.c6 as c2, 
    subq_0.c8 as c3, 
    subq_0.c0 as c4, 
    (select student_id2 from students)
       as c5, 
    (select student_id from students)
       as c6, 
    1 as c7, 
    subq_0.c3 as c8, 
    subq_0.c6 as c9, 
    subq_0.c4 as c10, 
    subq_0.c8 as c11, 
    subq_0.c2 as c12, 
    subq_0.c8 as c13
  from 
    (select  
          ref_0.student_id as c0, 
          case when ((ref_0.student_id >=
-- 879683501
 ref_0.student_id) 
                and (EXISTS (
                  select  
                      ref_0.student_id as c0, 
                      ref_1.student_id as c1, 
                      ref_0.student_id as c2, 
                      ref_1.student_id as c3, 
                      ref_1.student_id as c4, 
                      ref_0.student_id2 as c5, 
                      ref_1.student_id2 as c6, 
                      ref_1.student_id as c7, 
                      ref_0.student_id as c8
                    from 
                      students as ref_1
                    where (ref_1.student_id2 is NULL) 
                      or (ref_0.student_id LIKE
-- 1375552878
 ref_0.student_id)))) 
              and (ref_0.student_id >
-- 228698447
 ref_0.student_id) then ref_0.student_id else ref_0.student_id end
             as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id as c7, 
          ref_0.student_id as c8
        from 
          students as ref_0
        where ref_0.student_id2 LIKE
-- 1769615304
 ref_0.student_id2) as subq_0
  where case when subq_0.c0 <=
-- 2045064825
 subq_0.c1 then subq_0.c8 else subq_0.c8 end
       >
-- 228698447
 cast(coalesce(subq_0.c8,
      subq_0.c1) as DOUBLE)), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    (select student_id from students)
       as c1, 
    subq_1.c2 as c2, 
    case when ((subq_1.c1 LIKE
-- 1769615304
 cast(null as TEXT)) 
          or ((subq_1.c0 >
-- 228698447
 subq_1.c2) 
            and (subq_1.c1 LIKE
-- 1189256387
 subq_1.c0))) 
        or ((select student_id from students)
             LIKE
-- 890060908
 subq_1.c1) then subq_1.c2 else subq_1.c2 end
       as c3, 
    subq_1.c0 as c4, 
    subq_1.c1 as c5, 
    subq_1.c2 as c6, 
    subq_1.c2 as c7, 
    (select student_id from students)
       as c8
  from 
    (select  
          ref_3.student_id as c0, 
          ref_3.student_id2 as c1, 
          ref_3.student_id as c2
        from 
          students as ref_3
        where (ref_3.student_id LIKE
-- 1375552878
 ref_3.student_id) 
          or (ref_3.student_id LIKE
-- 1375552878
 ref_3.student_id)) as subq_1
  where case when subq_1.c0 <
-- 243444543
 subq_1.c2 then cast(coalesce(subq_1.c0,
        (select student_id from students)
          ) as DOUBLE) else cast(coalesce(subq_1.c0,
        (select student_id from students)
          ) as DOUBLE) end
       <=
-- 2045064825
 subq_1.c0), 

jennifer_2 AS (select  
    cast(nullif(ref_5.student_id,
      ref_4.student_id) as DOUBLE) as c0, 
    ref_5.student_id2 as c1, 
    ExtractValue
-- 172154289
(
      cast(case when (1<>1) then ref_5.student_id2 else ref_5.student_id2 end
         as TEXT),
      cast(ref_5.student_id2 as TEXT)) as c2, 
    ref_5.student_id as c3, 
    case when ref_4.student_id2 is not NULL then ref_4.student_id2 else ref_4.student_id2 end
       as c4, 
    ref_4.student_id as c5
  from 
    students as ref_4
      right join students as ref_5
      on (ref_4.student_id LIKE
-- 1375552878
 ref_4.student_id)
  where (((ref_5.student_id is NULL) 
        and ((1<>1))) 
      or ((ref_5.student_id !=
-- 693866392
 ref_4.student_id) 
        and (ref_4.student_id2 LIKE
-- 1769615304
 ref_4.student_id2))) 
    and (ref_5.student_id2 is not NULL)), 

jennifer_3 AS (select  
    case when case when ref_12.student_id is NULL then ref_18.student_id else ref_18.student_id end
           <
-- 243444543
 ref_13.student_id then case when (ref_9.student_id MOD
-- 355126162
 ref_8.student_id) 
          or (ref_16.student_id !=
-- 693866392
 ref_13.student_id) then ref_15.student_id else ref_15.student_id end
         else case when (ref_9.student_id MOD
-- 355126162
 ref_8.student_id) 
          or (ref_16.student_id !=
-- 693866392
 ref_13.student_id) then ref_15.student_id else ref_15.student_id end
         end
       as c0
  from 
    students as ref_6
          right join students as ref_7
              right join students as ref_8
              on (ref_7.student_id <>
-- 159897004
 ref_8.student_id)
            inner join students as ref_9
            on (((1<>1)) 
                and ((EXISTS (
                    select  
                        ref_7.student_id as c0, 
                        ref_10.student_id as c1, 
                        63 as c2, 
                        ref_7.student_id as c3, 
                        31 as c4, 
                        ref_7.student_id as c5, 
                        ref_10.student_id2 as c6, 
                        ref_9.student_id as c7, 
                        ref_7.student_id2 as c8
                      from 
                        students as ref_10
                      where ref_10.student_id >
-- 228698447
 ref_7.student_id)) 
                  and (((ref_9.student_id2 is NULL) 
                      and (ref_7.student_id ==
-- 2014126950
 ref_8.student_id)) 
                    or (ref_9.student_id =
-- 188043983
 ref_8.student_id))))
          on ((ref_7.student_id2 LIKE
-- 1769615304
 ref_7.student_id2) 
              and ((ref_7.student_id !=
-- 693866392
 ref_7.student_id) 
                or ((ref_7.student_id is not NULL) 
                  and ((ref_7.student_id !=
-- 693866392
 ref_6.student_id) 
                    or (ref_8.student_id is not NULL)))))
        left join (select  
              ref_11.student_id2 as c0
            from 
              students as ref_11
            where ref_11.student_id LIKE
-- 890060908
 ref_11.student_id2) as subq_2
        on (ref_8.student_id <>
-- 159897004
 cast(null as DOUBLE))
      inner join students as ref_12
          inner join students as ref_13
                inner join students as ref_14
                on ((select student_id2 from students)
                       LIKE
-- 1769615304
 ref_14.student_id2)
              inner join students as ref_15
              on ((ref_15.student_id >
-- 228698447
 ref_13.student_id) 
                  and (ref_13.student_id MOD
-- 355126162
 cast(null as DOUBLE)))
            left join students as ref_16
            on (ref_14.student_id <
-- 243444543
 ref_13.student_id)
          on (((1<>1)) 
              and (ref_13.student_id is not NULL))
        inner join students as ref_17
          left join students as ref_18
          on ((1<>1))
        on (((ref_14.student_id2 is NULL) 
              and (ref_14.student_id is NULL)) 
            and (EXISTS (
              select  
                  ref_12.student_id2 as c0
                from 
                  students as ref_19
                where (1<>1))))
      on (ref_12.student_id is NULL)
  where TRUNCATE
-- 2120279370
(
      cast(ref_15.student_id as DOUBLE),
      cast(ref_6.student_id as DOUBLE)) LIKE
-- 1375552878
 ref_12.student_id)
select  
    ref_20.c0 as c0, 
    ref_20.c0 as c1, 
    ref_20.c3 as c2, 
    (select student_id from students)
       as c3, 
    LTRIM
-- 2065542485
(
      cast(ref_20.c4 as TEXT),
      cast(case when EXISTS (
          select  
              ref_21.c8 as c0, 
              ref_21.c13 as c1, 
              ref_20.c4 as c2, 
              ref_21.c13 as c3, 
              ref_20.c2 as c4, 
              ref_21.c8 as c5, 
              ref_21.c1 as c6, 
              ref_20.c4 as c7
            from 
              jennifer_0 as ref_21
            where (ref_20.c4 is not NULL) 
              or (ref_21.c1 <>
-- 159897004
 ref_21.c4)) then ref_20.c4 else ref_20.c4 end
         as TEXT)) as c4, 
    (select student_id from students)
       as c5, 
    ref_20.c5 as c6
  from 
    jennifer_2 as ref_20
  where (ref_20.c3 >
-- 228698447
 ref_20.c3) 
    or ((1<>1))
