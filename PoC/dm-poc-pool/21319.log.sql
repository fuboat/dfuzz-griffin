WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          ref_0.student_id as c0
        from 
          students as ref_0
        where ((1<>1)) 
          or (EXISTS (
            select  
                ref_1.student_id as c0, 
                26 as c1, 
                ref_2.student_id as c2, 
                ref_1.student_id as c3
              from 
                students as ref_1
                  inner join students as ref_2
                  on (ref_1.student_id = ref_2.student_id )
              where ref_1.student_id is NULL))) as subq_0
  where (EXISTS (
      select  
          ref_3.student_id as c0, 
          ref_3.student_id as c1, 
          ref_3.student_id as c2, 
          ref_3.student_id as c3, 
          (select student_id from students)
             as c4
        from 
          students as ref_3
        where subq_0.c0 <=
-- 310094165
 ref_3.student_id)) 
    or (subq_0.c0 >=
-- 822500760
 subq_0.c0)), 

jennifer_1 AS (select  
    ref_5.student_id as c0, 
    subq_2.c6 as c1, 
    subq_1.c1 as c2, 
    subq_2.c2 as c3, 
    subq_1.c2 as c4, 
    subq_1.c1 as c5
  from 
    (select  
            ref_4.student_id as c0, 
            ref_4.student_id as c1, 
            ref_4.student_id as c2
          from 
            students as ref_4
          where ref_4.student_id LIKE
-- 1969044901
 ref_4.student_id) as subq_1
      inner join students as ref_5
          inner join students as ref_6
          on ((ref_5.student_id LIKE
-- 1969044901
 ref_5.student_id) 
              or (ref_6.student_id <
-- 1881346364
 cast(null as DOUBLE)))
        left join (select  
              ref_8.student_id as c0, 
              ref_7.student_id as c1, 
              ref_7.student_id as c2, 
              ref_7.student_id as c3, 
              ref_7.student_id as c4, 
              ref_8.student_id as c5, 
              ref_7.student_id as c6, 
              ref_7.student_id as c7
            from 
              students as ref_7
                inner join students as ref_8
                on ((ref_7.student_id <
-- 1881346364
 cast(null as DOUBLE)) 
                    or (ref_8.student_id !=
-- 311760060
 ref_8.student_id))
            where ref_8.student_id <=
-- 310094165
 cast(null as DOUBLE)) as subq_2
        on (subq_2.c6 <
-- 1881346364
 subq_2.c7)
      on (subq_1.c1 = subq_2.c0 )
  where cast(coalesce(subq_2.c3,
      subq_2.c6) as DOUBLE) >=
-- 822500760
 subq_2.c7), 

jennifer_2 AS (select  
    ref_12.student_id as c0
  from 
    (select  
            ref_9.student_id as c0, 
            ref_9.student_id as c1
          from 
            students as ref_9
          where ref_9.student_id <>
-- 532966009
 ref_9.student_id) as subq_3
      left join (select  
              ref_11.student_id as c0, 
              ref_10.student_id as c1, 
              ref_11.student_id as c2, 
              ref_11.student_id as c3, 
              ref_10.student_id as c4, 
              ref_11.student_id as c5, 
              ref_11.student_id as c6, 
              (select student_id from students)
                 as c7, 
              ref_11.student_id as c8, 
              ref_10.student_id as c9, 
              ref_10.student_id as c10
            from 
              students as ref_10
                inner join students as ref_11
                on ((1<>1))
            where (ref_11.student_id !=
-- 311760060
 ref_10.student_id) 
              or (ref_10.student_id =
-- 1828209943
 ref_10.student_id)) as subq_4
        left join students as ref_12
        on (subq_4.c9 <>
-- 532966009
 subq_4.c2)
      on (subq_4.c3 ==
-- 1146975669
 subq_3.c1)
  where (subq_4.c9 >
-- 2132262458
 ref_12.student_id) 
    or ((1=1))), 

jennifer_3 AS (select  
    case when (1=1) then subq_5.c0 else subq_5.c0 end
       as c0, 
    subq_5.c0 as c1, 
    TRIM
-- 816664702
(
      cast(subq_5.c1 as DOUBLE)) as c2
  from 
    (select  
          ref_13.student_id as c0, 
          ref_13.student_id as c1, 
          case when EXISTS (
              select  
                  (select student_id from students)
                     as c0, 
                  ref_13.student_id as c1, 
                  ref_14.student_id as c2, 
                  (select student_id from students)
                     as c3, 
                  ref_14.student_id as c4, 
                  ref_13.student_id as c5, 
                  ref_13.student_id as c6, 
                  ref_13.student_id as c7, 
                  ref_14.student_id as c8, 
                  ref_13.student_id as c9
                from 
                  students as ref_14
                where ref_13.student_id LIKE
-- 1969044901
 ref_13.student_id) then ref_13.student_id else ref_13.student_id end
             as c2
        from 
          students as ref_13
        where ref_13.student_id ==
-- 1146975669
 ref_13.student_id) as subq_5
  where subq_5.c1 =
-- 1828209943
 case when subq_5.c2 is not NULL then subq_5.c2 else subq_5.c2 end
      )
select  
    ASIN
-- 2071065054
(
      cast(cast(null as DOUBLE) as DOUBLE)) as c0, 
    cast(coalesce(subq_6.c0,
      case when cast(null as DOUBLE) MOD
-- 1428800553
 ref_17.c0 then subq_7.c0 else subq_7.c0 end
        ) as DOUBLE) as c1, 
    ref_17.c0 as c2, 
    subq_7.c0 as c3, 
    case when case when subq_7.c1 =
-- 1828209943
 ref_17.c1 then ref_17.c0 else ref_17.c0 end
           is not NULL then ref_15.c0 else ref_15.c0 end
       as c4, 
    subq_7.c0 as c5, 
    ref_16.c0 as c6, 
    REGEXP_INSTR
-- 2115172467
(
      cast(case when (subq_7.c0 <
-- 1881346364
 ref_15.c0) 
          or (ref_15.c0 <
-- 1881346364
 subq_7.c0) then subq_7.c1 else subq_7.c1 end
         as DOUBLE),
      cast(DEGREES
-- 498900178
(
        cast(subq_7.c0 as DOUBLE)) as DOUBLE)) as c7, 
    RTRIM
-- 1470490118
(
      cast(ref_17.c0 as DOUBLE)) as c8, 
    COALESCE
-- 1813284967
(
      cast(ref_17.c0 as DOUBLE)) as c9, 
    ref_16.c0 as c10, 
    ref_16.c1 as c11, 
    cast(coalesce(subq_6.c0,
      subq_7.c0) as DOUBLE) as c12, 
    ref_15.c0 as c13, 
    subq_7.c0 as c14, 
    subq_6.c0 as c15, 
    ref_16.c1 as c16, 
    ref_16.c0 as c17, 
    ref_15.c0 as c18, 
    subq_6.c0 as c19, 
    case when (subq_6.c0 >=
-- 822500760
 subq_6.c0) 
        and ((((ref_16.c0 >=
-- 822500760
 subq_7.c1) 
              or (ref_16.c0 <=
-- 310094165
 ref_16.c0)) 
            or (ref_16.c0 is not NULL)) 
          or (ref_16.c1 =
-- 1828209943
 cast(null as DOUBLE))) then ref_15.c0 else ref_15.c0 end
       as c20, 
    cast(nullif(52,
      case when (1=1) then 54 else 54 end
        ) as INT) as c21, 
    subq_6.c0 as c22, 
    subq_6.c0 as c23, 
    ref_15.c0 as c24, 
    ref_15.c0 as c25, 
    subq_6.c0 as c26
  from 
    jennifer_2 as ref_15
          right join jennifer_0 as ref_16
            inner join jennifer_0 as ref_17
            on (ref_17.c0 ==
-- 1146975669
 ref_17.c0)
          on ((1=1))
        inner join (select  
              ref_19.c1 as c0
            from 
              jennifer_3 as ref_18
                inner join jennifer_3 as ref_19
                on (ref_18.c0 >=
-- 822500760
 cast(null as DOUBLE))
            where ref_18.c1 !=
-- 311760060
 ref_19.c1) as subq_6
        on (ref_16.c0 = subq_6.c0 )
      left join (select  
            ref_20.student_id as c0, 
            ref_20.student_id as c1
          from 
            students as ref_20
          where (ref_20.student_id ==
-- 1146975669
 ref_20.student_id) 
            or ((1<>1))) as subq_7
      on (ref_17.c0 = subq_7.c0 )
  where ref_16.c1 is NULL
