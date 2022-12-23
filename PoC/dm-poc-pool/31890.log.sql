WITH 
jennifer_0 AS (select  
    ref_5.student_id as c0, 
    ref_8.student_id as c1, 
    RPAD
-- 419786226
(
      cast(case when subq_0.c16 >
-- 228698447
 ref_8.student_id then subq_0.c5 else subq_0.c5 end
         as TEXT),
      cast(subq_0.c13 as DOUBLE)) as c2, 
    case when ((subq_0.c7 LIKE
-- 1375552878
 ref_0.student_id) 
          and (subq_0.c0 <>
-- 159897004
 subq_0.c7)) 
        or ((1=1)) then 16 else 16 end
       as c3, 
    cast(nullif(ref_6.student_id,
      subq_0.c13) as DOUBLE) as c4, 
    ref_7.student_id2 as c5, 
    ref_5.student_id2 as c6, 
    ref_2.student_id2 as c7, 
    ref_4.student_id2 as c8, 
    ref_5.student_id as c9, 
    (select student_id2 from students)
       as c10, 
    subq_0.c5 as c11, 
    ref_0.student_id as c12
  from 
    students as ref_0
            inner join students as ref_1
                inner join students as ref_2
                on (ref_1.student_id LIKE
-- 890060908
 ref_1.student_id2)
              left join students as ref_3
              on (ref_2.student_id2 is not NULL)
            on (ref_2.student_id ==
-- 2014126950
 cast(null as DOUBLE))
          left join students as ref_4
            inner join students as ref_5
              left join students as ref_6
              on (ref_5.student_id = ref_6.student_id )
            on (ref_5.student_id >=
-- 879683501
 ref_4.student_id)
          on (ref_2.student_id <=
-- 2045064825
 ref_6.student_id)
        inner join students as ref_7
          inner join students as ref_8
          on (ref_8.student_id =
-- 188043983
 ref_8.student_id)
        on (EXISTS (
            select  
                94 as c0, 
                ref_7.student_id2 as c1, 
                (select student_id from students)
                   as c2, 
                ref_8.student_id2 as c3, 
                ref_7.student_id2 as c4, 
                ref_4.student_id as c5, 
                ref_9.student_id as c6
              from 
                students as ref_9
                  inner join students as ref_10
                  on (ref_4.student_id <>
-- 159897004
 ref_5.student_id)
              where (1<>1)))
      left join (select  
            ref_11.student_id as c0, 
            ref_12.student_id2 as c1, 
            ref_11.student_id2 as c2, 
            ref_11.student_id2 as c3, 
            ref_11.student_id2 as c4, 
            ref_11.student_id2 as c5, 
            (select student_id2 from students)
               as c6, 
            ref_11.student_id as c7, 
            ref_11.student_id as c8, 
            ref_11.student_id2 as c9, 
            ref_11.student_id2 as c10, 
            ref_12.student_id as c11, 
            ref_11.student_id as c12, 
            ref_12.student_id as c13, 
            (select student_id2 from students)
               as c14, 
            ref_12.student_id2 as c15, 
            ref_11.student_id as c16, 
            56 as c17
          from 
            students as ref_11
              inner join students as ref_12
              on (ref_12.student_id <>
-- 159897004
 ref_12.student_id)
          where ref_11.student_id >=
-- 879683501
 ref_12.student_id) as subq_0
      on (ref_1.student_id !=
-- 693866392
 subq_0.c13)
  where subq_0.c11 =
-- 188043983
 subq_0.c11), 

jennifer_1 AS (select  
    subq_1.c4 as c0, 
    subq_1.c4 as c1, 
    subq_1.c3 as c2
  from 
    (select  
          ref_16.student_id2 as c0, 
          case when ((1<>1)) 
              or (EXISTS (
                select  
                    ref_16.student_id2 as c0, 
                    ref_15.student_id as c1, 
                    ref_18.student_id as c2
                  from 
                    students as ref_18
                  where ref_17.student_id LIKE
-- 1375552878
 ref_16.student_id)) then ref_17.student_id else ref_17.student_id end
             as c1, 
          ref_14.student_id as c2, 
          ref_14.student_id2 as c3, 
          ref_15.student_id2 as c4
        from 
          students as ref_13
            inner join students as ref_14
                inner join students as ref_15
                on ((1<>1))
              right join students as ref_16
                left join students as ref_17
                on (ref_16.student_id >
-- 228698447
 ref_17.student_id)
              on (ref_15.student_id >
-- 228698447
 ref_16.student_id)
            on (ref_15.student_id MOD
-- 355126162
 ref_15.student_id)
        where (select student_id from students)
             >=
-- 879683501
 ref_15.student_id) as subq_1
  where subq_1.c1 >=
-- 879683501
 subq_1.c1), 

jennifer_2 AS (select  
    ref_19.student_id as c0, 
    (select student_id2 from students)
       as c1, 
    ref_19.student_id2 as c2, 
    ref_19.student_id2 as c3, 
    ref_19.student_id2 as c4, 
    cast(coalesce(ref_19.student_id2,
      ref_19.student_id2) as TEXT) as c5, 
    ref_19.student_id as c6, 
    cast(coalesce(ref_19.student_id,
      ref_19.student_id) as DOUBLE) as c7
  from 
    students as ref_19
  where ref_19.student_id MOD
-- 355126162
 ref_19.student_id)
select  
    subq_2.c2 as c0, 
    subq_3.c0 as c1, 
    subq_3.c2 as c2, 
    subq_3.c0 as c3
  from 
    (select  
            ref_21.student_id as c0, 
            ref_20.c4 as c1, 
            ref_20.c0 as c2, 
            70 as c3, 
            ref_20.c7 as c4
          from 
            jennifer_2 as ref_20
              inner join students as ref_21
              on ((ref_21.student_id <>
-- 159897004
 ref_20.c0) 
                  or ((ref_21.student_id >
-- 228698447
 ref_20.c6) 
                    and ((select student_id2 from students)
                         LIKE
-- 1769615304
 ref_20.c5)))
          where ref_21.student_id is not NULL) as subq_2
      inner join (select  
              ref_22.student_id2 as c0, 
              ref_23.c6 as c1, 
              ref_22.student_id as c2
            from 
              students as ref_22
                right join jennifer_2 as ref_23
                on ((1<>1))
            where ref_23.c2 is NULL) as subq_3
        inner join (select  
              ref_24.c0 as c0, 
              ref_24.c2 as c1, 
              ref_24.c0 as c2, 
              ref_24.c2 as c3
            from 
              jennifer_1 as ref_24
            where EXISTS (
              select  
                  ref_25.student_id as c0, 
                  ref_24.c0 as c1, 
                  ref_24.c0 as c2, 
                  ref_25.student_id2 as c3, 
                  ref_24.c2 as c4, 
                  ref_24.c2 as c5, 
                  ref_24.c1 as c6, 
                  ref_25.student_id as c7, 
                  ref_24.c1 as c8, 
                  ref_25.student_id2 as c9, 
                  ref_24.c1 as c10, 
                  ref_25.student_id2 as c11, 
                  ref_24.c1 as c12, 
                  ref_24.c2 as c13
                from 
                  students as ref_25
                where (1<>1))) as subq_4
        on ((1<>1))
      on (subq_3.c1 MOD
-- 355126162
 subq_3.c1)
  where cast(null as DOUBLE) >=
-- 879683501
 cast(nullif(subq_2.c2,
      subq_3.c2) as DOUBLE)
