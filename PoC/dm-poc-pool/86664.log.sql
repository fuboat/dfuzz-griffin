WITH 
jennifer_0 AS (select  
    subq_0.c5 as c0, 
    subq_0.c2 as c1
  from 
    (select  
          SUBSTRING
-- 1816093525
(
            cast(ref_0.student_id as DOUBLE),
            cast(ref_0.student_id as DOUBLE)) as c0, 
          cast(coalesce(ref_0.student_id,
            ref_0.student_id) as DOUBLE) as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5
        from 
          students as ref_0
        where (ref_0.student_id =
-- 10236143
 ref_0.student_id) 
          or (ref_0.student_id2 LIKE
-- 888319401
 ref_0.student_id)) as subq_0
  where (1<>1)), 

jennifer_1 AS (select  
    cast(coalesce(subq_1.c1,
      subq_1.c0) as TEXT) as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    cast(coalesce(subq_1.c0,
      subq_1.c1) as TEXT) as c5, 
    13 as c6, 
    subq_1.c1 as c7, 
    subq_1.c1 as c8, 
    subq_1.c0 as c9, 
    62 as c10, 
    subq_1.c0 as c11
  from 
    (select  
          ref_1.student_id2 as c0, 
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0
                from 
                  students as ref_2
                where ref_2.student_id LIKE
-- 539679286
 ref_2.student_id2) then ref_1.student_id2 else ref_1.student_id2 end
             as c1
        from 
          students as ref_1
        where ref_1.student_id !=
-- 1871867786
 ref_1.student_id) as subq_1
  where (select student_id from students)
       <
-- 198168763
 REPLACE
-- 923466564
(
      cast(subq_1.c0 as TEXT),
      cast(case when EXISTS (
          select  
              29 as c0, 
              ref_3.student_id as c1, 
              subq_1.c1 as c2, 
              subq_1.c0 as c3, 
              ref_3.student_id2 as c4, 
              ref_4.student_id2 as c5, 
              80 as c6, 
              ref_3.student_id as c7, 
              subq_1.c1 as c8, 
              subq_1.c0 as c9, 
              subq_1.c1 as c10, 
              ref_4.student_id2 as c11, 
              ref_4.student_id2 as c12, 
              subq_1.c1 as c13, 
              ref_4.student_id as c14, 
              ref_3.student_id2 as c15, 
              ref_4.student_id as c16, 
              ref_4.student_id2 as c17, 
              subq_1.c1 as c18
            from 
              students as ref_3
                right join students as ref_4
                on (ref_3.student_id is NULL)
            where EXISTS (
              select  
                  ref_5.student_id2 as c0, 
                  ref_3.student_id as c1, 
                  subq_1.c0 as c2, 
                  (select student_id2 from students)
                     as c3, 
                  ref_4.student_id2 as c4, 
                  ref_3.student_id as c5, 
                  ref_5.student_id as c6, 
                  ref_4.student_id2 as c7, 
                  ref_3.student_id as c8, 
                  ref_4.student_id2 as c9, 
                  subq_1.c1 as c10, 
                  subq_1.c0 as c11, 
                  ref_3.student_id2 as c12, 
                  ref_4.student_id2 as c13, 
                  ref_4.student_id2 as c14
                from 
                  students as ref_5
                where EXISTS (
                  select  
                      ref_6.student_id as c0, 
                      subq_1.c0 as c1, 
                      17 as c2, 
                      subq_1.c0 as c3, 
                      ref_3.student_id as c4, 
                      subq_1.c0 as c5, 
                      ref_4.student_id as c6, 
                      ref_6.student_id as c7
                    from 
                      students as ref_6
                    where (select student_id from students)
                         LIKE
-- 539679286
 ref_5.student_id2))) then cast(null as DOUBLE) else cast(null as DOUBLE) end
         as DOUBLE))), 

jennifer_2 AS (select  
    (select student_id2 from students)
       as c0, 
    ref_7.student_id2 as c1, 
    ref_7.student_id2 as c2, 
    ref_7.student_id as c3
  from 
    students as ref_7
  where ref_7.student_id ==
-- 866423704
 ref_7.student_id), 

jennifer_3 AS (select  
    ref_11.student_id as c0
  from 
    (select  
            (select student_id2 from students)
               as c0, 
            ref_9.student_id as c1, 
            ref_8.student_id2 as c2, 
            ref_8.student_id2 as c3
          from 
            students as ref_8
                right join students as ref_9
                on (ref_8.student_id = ref_9.student_id )
              inner join students as ref_10
              on (ref_9.student_id = ref_10.student_id )
          where ref_10.student_id MOD
-- 247117849
 ref_9.student_id) as subq_2
      inner join students as ref_11
        inner join students as ref_12
        on (ref_12.student_id LIKE
-- 1113339341
 ref_12.student_id)
      on ((1=1))
  where cast(null as TEXT) LIKE
-- 1455512935
 ref_11.student_id2), 

jennifer_4 AS (select  
    cast(coalesce(subq_3.c0,
      subq_3.c0) as INT) as c0, 
    subq_3.c0 as c1, 
    subq_3.c0 as c2, 
    subq_3.c0 as c3, 
    subq_3.c0 as c4
  from 
    (select  
          56 as c0
        from 
          students as ref_13
              right join students as ref_14
              on (ref_14.student_id <=
-- 1681701618
 ref_13.student_id)
            right join students as ref_15
            on ((1<>1))
        where ref_14.student_id2 LIKE
-- 888319401
 ref_14.student_id) as subq_3
  where cast(null as DOUBLE) !=
-- 1871867786
 (select student_id from students)
      )
select  
    subq_5.c3 as c0, 
    ref_19.c3 as c1, 
    cast(nullif(subq_5.c0,
      subq_4.c8) as INT) as c2, 
    subq_4.c4 as c3, 
    subq_5.c2 as c4, 
    4 as c5, 
    ref_19.c2 as c6, 
    ref_19.c2 as c7, 
    case when (select student_id2 from students)
           LIKE
-- 1455512935
 subq_4.c9 then subq_4.c3 else subq_4.c3 end
       as c8, 
    subq_4.c5 as c9
  from 
    (select  
            ref_16.student_id as c0, 
            ref_16.student_id as c1, 
            ref_16.student_id2 as c2, 
            ref_16.student_id2 as c3, 
            ref_16.student_id as c4, 
            ref_16.student_id2 as c5, 
            ref_16.student_id as c6, 
            ref_16.student_id2 as c7, 
            90 as c8, 
            ref_16.student_id2 as c9, 
            (select student_id from students)
               as c10
          from 
            students as ref_16
          where (EXISTS (
              select  
                  ref_17.student_id as c0, 
                  ref_16.student_id as c1, 
                  ref_17.student_id as c2, 
                  ref_17.student_id as c3, 
                  ref_16.student_id2 as c4, 
                  ref_17.student_id2 as c5, 
                  ref_16.student_id2 as c6, 
                  ref_17.student_id as c7, 
                  ref_16.student_id as c8, 
                  ref_17.student_id as c9, 
                  ref_16.student_id as c10, 
                  ref_17.student_id as c11, 
                  ref_16.student_id2 as c12
                from 
                  students as ref_17
                where (ref_17.student_id <>
-- 153354246
 ref_16.student_id) 
                  and (ref_17.student_id is not NULL))) 
            or (ref_16.student_id2 LIKE
-- 1455512935
 ref_16.student_id2)) as subq_4
      left join (select  
              ref_18.c10 as c0, 
              ref_18.c7 as c1, 
              ref_18.c10 as c2, 
              ref_18.c4 as c3
            from 
              jennifer_1 as ref_18
            where ref_18.c2 is not NULL) as subq_5
        left join jennifer_4 as ref_19
        on (subq_5.c0 = ref_19.c0 )
      on ((subq_4.c5 is not NULL) 
          or ((subq_4.c0 MOD
-- 247117849
 subq_4.c0) 
            or (EXISTS (
              select  
                  ref_20.c1 as c0, 
                  ref_19.c4 as c1, 
                  ref_20.c1 as c2, 
                  ref_20.c3 as c3, 
                  subq_5.c1 as c4, 
                  subq_5.c3 as c5, 
                  ref_19.c1 as c6, 
                  subq_4.c5 as c7, 
                  ref_20.c2 as c8, 
                  14 as c9, 
                  subq_5.c3 as c10, 
                  ref_20.c0 as c11
                from 
                  jennifer_2 as ref_20
                where subq_4.c1 ==
-- 866423704
 subq_4.c10))))
  where subq_4.c10 ==
-- 866423704
 COT
-- 110783059
(
      cast(subq_4.c6 as DOUBLE))
