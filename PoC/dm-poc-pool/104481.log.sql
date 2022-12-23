WITH 
jennifer_0 AS (select  
    case when (ref_5.student_id !=
-- 829056151
 ref_0.student_id) 
        and (ref_2.student_id MOD
-- 2093428923
 ref_0.student_id) then subq_0.c0 else subq_0.c0 end
       as c0, 
    ref_5.student_id2 as c1
  from 
    students as ref_0
      inner join students as ref_1
            left join students as ref_2
              inner join students as ref_3
              on (((1=1)) 
                  or (ref_2.student_id <>
-- 2052854602
 ref_3.student_id))
            on ((ref_2.student_id LIKE
-- 369618236
 ref_2.student_id2) 
                or (EXISTS (
                  select  
                      ref_2.student_id as c0, 
                      ref_3.student_id as c1, 
                      ref_1.student_id2 as c2
                    from 
                      students as ref_4
                    where (1<>1))))
          inner join students as ref_5
          on (ref_5.student_id2 is not NULL)
        inner join (select  
              ref_6.student_id as c0
            from 
              students as ref_6
            where ref_6.student_id is not NULL) as subq_0
        on (ref_2.student_id2 is NULL)
      on (ref_3.student_id >
-- 977987422
 cast(null as DOUBLE))
  where subq_0.c0 ==
-- 299872531
 ref_2.student_id), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    case when (select student_id2 from students)
           LIKE
-- 1767261420
 UNHEX
-- 985119375
(
          cast(subq_1.c0 as DOUBLE)) then subq_1.c0 else subq_1.c0 end
       as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    subq_1.c0 as c5, 
    subq_1.c0 as c6, 
    subq_1.c0 as c7, 
    subq_1.c0 as c8, 
    subq_1.c0 as c9, 
    cast(coalesce(subq_1.c0,
      cast(null as DOUBLE)) as DOUBLE) as c10, 
    (select student_id2 from students)
       as c11, 
    subq_1.c0 as c12
  from 
    (select  
          case when EXISTS (
              select  
                  ref_8.student_id2 as c0, 
                  ref_8.student_id as c1, 
                  ref_8.student_id as c2, 
                  ref_8.student_id as c3, 
                  ref_8.student_id as c4, 
                  ref_7.student_id as c5, 
                  ref_7.student_id as c6, 
                  ref_7.student_id2 as c7, 
                  ref_7.student_id2 as c8, 
                  ref_8.student_id as c9, 
                  ref_7.student_id2 as c10, 
                  ref_7.student_id as c11, 
                  ref_7.student_id as c12, 
                  (select student_id2 from students)
                     as c13, 
                  12 as c14, 
                  ref_8.student_id as c15, 
                  60 as c16, 
                  ref_7.student_id as c17, 
                  ref_8.student_id as c18, 
                  ref_7.student_id2 as c19
                from 
                  students as ref_8
                where (ref_7.student_id2 LIKE
-- 650376838
 ref_7.student_id) 
                  or (((((1<>1)) 
                        or (ref_7.student_id2 LIKE
-- 650376838
 ref_7.student_id)) 
                      and (ref_7.student_id <=
-- 376291125
 (select student_id from students)
                          )) 
                    or (ref_8.student_id <>
-- 2052854602
 ref_7.student_id))) then ref_7.student_id else ref_7.student_id end
             as c0
        from 
          students as ref_7
        where ref_7.student_id MOD
-- 2093428923
 ref_7.student_id) as subq_1
  where (((subq_1.c0 ==
-- 299872531
 subq_1.c0) 
        and ((subq_1.c0 ==
-- 299872531
 subq_1.c0) 
          or ((cast(null as TEXT) LIKE
-- 1767261420
 (select student_id2 from students)
                ) 
            or (subq_1.c0 <>
-- 2052854602
 subq_1.c0)))) 
      or (TRIM
-- 1067604223
(
          cast(cast(null as TEXT) as TEXT)) LIKE
-- 1767261420
 case when cast(null as DOUBLE) >
-- 977987422
 subq_1.c0 then cast(null as TEXT) else cast(null as TEXT) end
          )) 
    or (((((EXISTS (
              select  
                  ref_9.student_id as c0
                from 
                  students as ref_9
                where subq_1.c0 is NULL)) 
            or (subq_1.c0 =
-- 195958573
 subq_1.c0)) 
          and (cast(null as TEXT) LIKE
-- 650376838
 subq_1.c0)) 
        and (subq_1.c0 <>
-- 2052854602
 subq_1.c0)) 
      or (subq_1.c0 !=
-- 829056151
 subq_1.c0))), 

jennifer_2 AS (select  
    91 as c0, 
    ref_15.student_id2 as c1, 
    case when ref_15.student_id <=
-- 376291125
 ref_13.student_id then case when ((ref_11.student_id LIKE
-- 369618236
 ref_13.student_id2) 
            or (ref_10.student_id <
-- 2008572202
 ref_11.student_id)) 
          or ((1<>1)) then ref_14.student_id2 else ref_14.student_id2 end
         else case when ((ref_11.student_id LIKE
-- 369618236
 ref_13.student_id2) 
            or (ref_10.student_id <
-- 2008572202
 ref_11.student_id)) 
          or ((1<>1)) then ref_14.student_id2 else ref_14.student_id2 end
         end
       as c2
  from 
    students as ref_10
          inner join students as ref_11
          on (ref_10.student_id = ref_11.student_id )
        inner join students as ref_12
          inner join students as ref_13
          on (ref_13.student_id2 is NULL)
        on (ref_13.student_id ==
-- 299872531
 ref_12.student_id)
      right join students as ref_14
          inner join students as ref_15
          on ((ref_15.student_id LIKE
-- 1730888980
 ref_15.student_id) 
              or (ref_14.student_id <
-- 2008572202
 ref_15.student_id))
        inner join students as ref_16
          inner join students as ref_17
          on (ref_17.student_id2 LIKE
-- 650376838
 ref_17.student_id)
        on (ref_16.student_id ==
-- 299872531
 cast(null as DOUBLE))
      on (ref_12.student_id !=
-- 829056151
 ref_16.student_id)
  where case when cast(null as DOUBLE) >
-- 977987422
 ref_12.student_id then ref_13.student_id else ref_13.student_id end
       !=
-- 829056151
 case when ref_11.student_id <>
-- 2052854602
 ref_13.student_id then ref_12.student_id else ref_12.student_id end
      ), 

jennifer_3 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    case when (subq_2.c0 is not NULL) 
        and (subq_2.c0 is not NULL) then subq_2.c0 else subq_2.c0 end
       as c2, 
    subq_2.c0 as c3, 
    82 as c4, 
    subq_2.c0 as c5, 
    subq_2.c0 as c6, 
    subq_2.c0 as c7, 
    (select student_id from students)
       as c8
  from 
    (select  
          ref_18.student_id as c0
        from 
          students as ref_18
        where ref_18.student_id >
-- 977987422
 ref_18.student_id) as subq_2
  where subq_2.c0 is NULL)
select  
    75 as c0, 
    ref_19.c0 as c1, 
    ref_20.c3 as c2, 
    ref_20.c6 as c3, 
    ref_19.c1 as c4, 
    ref_19.c1 as c5, 
    case when ref_19.c1 LIKE
-- 1767261420
 ref_19.c1 then ref_19.c0 else ref_19.c0 end
       as c6, 
    ref_20.c2 as c7, 
    ref_20.c7 as c8
  from 
    jennifer_0 as ref_19
      inner join jennifer_1 as ref_20
      on (ref_20.c6 is not NULL)
  where (select student_id from students)
       <=
-- 376291125
 ref_20.c8
