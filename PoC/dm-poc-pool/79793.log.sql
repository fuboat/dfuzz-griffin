WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0, 
    ASCII
-- 643520498
(
      cast(ref_0.student_id2 as TEXT)) as c1, 
    ref_0.student_id2 as c2
  from 
    students as ref_0
  where (select student_id from students)
       <=
-- 2045064825
 ref_0.student_id), 

jennifer_1 AS (select  
    subq_2.c2 as c0, 
    subq_1.c0 as c1
  from 
    (select  
              ref_1.student_id as c0
            from 
              students as ref_1
            where (1=1)) as subq_0
        inner join (select  
                ref_2.student_id as c0, 
                ref_2.student_id2 as c1
              from 
                students as ref_2
              where (1<>1)) as subq_1
          left join students as ref_3
          on (EXISTS (
              select  
                  (select student_id from students)
                     as c0, 
                  subq_1.c0 as c1, 
                  subq_1.c0 as c2, 
                  ref_4.student_id2 as c3, 
                  ref_4.student_id as c4
                from 
                  students as ref_4
                where ref_4.student_id is NULL))
        on (ref_3.student_id2 is not NULL)
      left join (select  
            ref_5.student_id2 as c0, 
            ref_5.student_id as c1, 
            ref_5.student_id2 as c2
          from 
            students as ref_5
              right join students as ref_6
              on ((1=1))
          where ref_6.student_id2 is not NULL) as subq_2
      on (subq_2.c0 is not NULL)
  where (subq_1.c0 LIKE
-- 1375552878
 subq_1.c0) 
    or (subq_0.c0 <>
-- 159897004
 subq_0.c0)), 

jennifer_2 AS (select  
    cast(coalesce(subq_3.c2,
      subq_3.c2) as DOUBLE) as c0
  from 
    (select  
          ref_7.student_id as c0, 
          ref_7.student_id as c1, 
          case when EXISTS (
              select  
                  ref_7.student_id as c0, 
                  ref_7.student_id as c1
                from 
                  students as ref_8
                where ref_7.student_id LIKE
-- 890060908
 ref_8.student_id2) then ref_7.student_id else ref_7.student_id end
             as c2, 
          ref_7.student_id as c3, 
          ref_7.student_id2 as c4
        from 
          students as ref_7
        where ref_7.student_id =
-- 188043983
 ref_7.student_id) as subq_3
  where EXISTS (
    select  
        subq_3.c2 as c0, 
        subq_3.c0 as c1, 
        subq_4.c0 as c2, 
        subq_3.c1 as c3, 
        subq_4.c3 as c4, 
        case when subq_3.c0 >=
-- 879683501
 subq_3.c1 then subq_4.c3 else subq_4.c3 end
           as c5, 
        subq_3.c2 as c6, 
        (select student_id2 from students)
           as c7, 
        subq_4.c0 as c8, 
        28 as c9, 
        subq_4.c0 as c10
      from 
        (select  
              subq_3.c2 as c0, 
              (select student_id from students)
                 as c1, 
              (select student_id2 from students)
                 as c2, 
              ref_9.student_id2 as c3
            from 
              students as ref_9
            where ref_9.student_id MOD
-- 355126162
 subq_3.c0) as subq_4
      where subq_4.c1 LIKE
-- 1375552878
 subq_4.c1)), 

jennifer_3 AS (select  
    ref_10.student_id2 as c0, 
    ref_10.student_id as c1, 
    15 as c2, 
    cast(coalesce(case when ref_10.student_id2 LIKE
-- 1769615304
 ref_10.student_id2 then ref_10.student_id else ref_10.student_id end
        ,
      ref_10.student_id) as DOUBLE) as c3, 
    ref_10.student_id2 as c4, 
    (select student_id from students)
       as c5, 
    ref_10.student_id as c6, 
    ref_10.student_id2 as c7, 
    ref_10.student_id2 as c8, 
    ref_10.student_id as c9, 
    ref_10.student_id as c10, 
    cast(coalesce(ref_10.student_id,
      ref_10.student_id) as DOUBLE) as c11, 
    ref_10.student_id as c12
  from 
    students as ref_10
  where cast(null as DOUBLE) >
-- 228698447
 cast(coalesce(ref_10.student_id,
      SUBSTR
-- 1953433063
(
        cast(case when EXISTS (
            select  
                ref_12.student_id as c0, 
                ref_10.student_id2 as c1, 
                ref_10.student_id as c2, 
                ref_12.student_id as c3, 
                ref_12.student_id2 as c4
              from 
                students as ref_11
                  inner join students as ref_12
                  on (EXISTS (
                      select  
                          ref_10.student_id2 as c0, 
                          ref_10.student_id2 as c1, 
                          ref_11.student_id as c2, 
                          ref_13.student_id as c3, 
                          ref_13.student_id as c4, 
                          ref_13.student_id2 as c5, 
                          ref_10.student_id2 as c6
                        from 
                          students as ref_13
                        where ref_12.student_id MOD
-- 355126162
 ref_13.student_id))
              where ref_11.student_id is not NULL) then ref_10.student_id2 else ref_10.student_id2 end
           as TEXT))) as DOUBLE)), 

jennifer_4 AS (select  
    subq_5.c0 as c0, 
    subq_5.c0 as c1, 
    case when (subq_5.c0 LIKE
-- 1375552878
 subq_5.c0) 
        or (cast(null as TEXT) LIKE
-- 1769615304
 (select student_id2 from students)
            ) then case when subq_5.c0 LIKE
-- 890060908
 cast(null as TEXT) then subq_5.c0 else subq_5.c0 end
         else case when subq_5.c0 LIKE
-- 890060908
 cast(null as TEXT) then subq_5.c0 else subq_5.c0 end
         end
       as c2, 
    subq_5.c0 as c3, 
    83 as c4, 
    subq_5.c0 as c5
  from 
    (select  
          ref_14.student_id as c0
        from 
          students as ref_14
        where cast(null as DOUBLE) <>
-- 159897004
 ref_14.student_id) as subq_5
  where (subq_5.c0 <=
-- 2045064825
 subq_5.c0) 
    or ((subq_5.c0 LIKE
-- 890060908
 case when subq_5.c0 =
-- 188043983
 subq_5.c0 then (select student_id2 from students)
             else (select student_id2 from students)
             end
          ) 
      and (subq_5.c0 MOD
-- 355126162
 subq_5.c0))), 

jennifer_5 AS (select  
    subq_7.c0 as c0, 
    case when EXISTS (
        select  
            ref_16.student_id as c0, 
            subq_7.c3 as c1, 
            subq_7.c1 as c2, 
            subq_7.c2 as c3, 
            subq_7.c3 as c4, 
            subq_7.c0 as c5, 
            ref_16.student_id as c6, 
            ref_16.student_id2 as c7, 
            ref_16.student_id as c8
          from 
            students as ref_16
          where subq_7.c2 ==
-- 2014126950
 subq_7.c1) then subq_7.c3 else subq_7.c3 end
       as c1, 
    subq_7.c1 as c2
  from 
    (select  
          (select student_id2 from students)
             as c0, 
          subq_6.c0 as c1, 
          subq_6.c0 as c2, 
          subq_6.c0 as c3
        from 
          (select  
                ref_15.student_id as c0, 
                ref_15.student_id as c1
              from 
                students as ref_15
              where ((1<>1)) 
                or (ref_15.student_id LIKE
-- 890060908
 ref_15.student_id2)) as subq_6
        where (1<>1)) as subq_7
  where cast(coalesce(case when subq_7.c0 LIKE
-- 1769615304
 subq_7.c0 then subq_7.c1 else subq_7.c1 end
        ,
      REPLACE
-- 1626717774
(
        cast(subq_7.c3 as DOUBLE),
        cast(subq_7.c0 as TEXT))) as DOUBLE) is NULL), 

jennifer_6 AS (select  
    45 as c0, 
    ref_17.student_id as c1, 
    ref_17.student_id as c2, 
    ref_17.student_id as c3
  from 
    students as ref_17
  where ref_17.student_id LIKE
-- 890060908
 ref_17.student_id2), 

jennifer_7 AS (select  
    28 as c0
  from 
    students as ref_18
        inner join (select  
              ref_19.student_id as c0, 
              ref_19.student_id2 as c1, 
              ref_19.student_id as c2
            from 
              students as ref_19
            where ref_19.student_id !=
-- 693866392
 ref_19.student_id) as subq_8
        on (ref_18.student_id = subq_8.c0 )
      left join students as ref_20
            left join students as ref_21
            on (ref_20.student_id = ref_21.student_id )
          inner join students as ref_22
            left join students as ref_23
            on ((ref_22.student_id <
-- 243444543
 ref_22.student_id) 
                or (ref_22.student_id <>
-- 159897004
 ref_22.student_id))
          on (ref_22.student_id >
-- 228698447
 ref_22.student_id)
        left join students as ref_24
        on ((ref_20.student_id <
-- 243444543
 ref_23.student_id) 
            or ((1<>1)))
      on (((1=1)) 
          and (ref_18.student_id LIKE
-- 1375552878
 subq_8.c0))
  where ref_18.student_id2 LIKE
-- 1189256387
 subq_8.c2)
select  
    subq_10.c5 as c0
  from 
    (select  
          subq_9.c0 as c0, 
          subq_9.c0 as c1, 
          subq_9.c0 as c2, 
          subq_9.c0 as c3, 
          subq_9.c0 as c4, 
          (select student_id2 from students)
             as c5, 
          subq_9.c0 as c6, 
          subq_9.c0 as c7
        from 
          (select  
                ref_25.c1 as c0
              from 
                jennifer_4 as ref_25
                  left join jennifer_2 as ref_26
                  on (ref_25.c0 <=
-- 2045064825
 ref_25.c0)
              where (select student_id from students)
                   is not NULL) as subq_9
        where (1=1)) as subq_10
  where subq_10.c7 <=
-- 2045064825
 cast(null as DOUBLE)
