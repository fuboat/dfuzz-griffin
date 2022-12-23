WITH 
jennifer_0 AS (select  
    subq_0.c3 as c0, 
    subq_0.c6 as c1, 
    subq_0.c6 as c2, 
    subq_0.c0 as c3, 
    subq_0.c7 as c4, 
    subq_0.c6 as c5, 
    subq_0.c1 as c6, 
    subq_0.c9 as c7, 
    subq_0.c6 as c8, 
    subq_0.c6 as c9, 
    subq_0.c6 as c10, 
    subq_0.c9 as c11, 
    subq_0.c2 as c12, 
    81 as c13, 
    subq_0.c7 as c14, 
    subq_0.c0 as c15, 
    subq_0.c4 as c16, 
    subq_0.c0 as c17, 
    subq_0.c9 as c18, 
    subq_0.c5 as c19, 
    subq_0.c1 as c20, 
    subq_0.c1 as c21, 
    subq_0.c8 as c22
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id2 as c7, 
          ref_0.student_id as c8, 
          ref_0.student_id2 as c9
        from 
          students as ref_0
        where ref_0.student_id LIKE
-- 1348274198
 ref_0.student_id2) as subq_0
  where subq_0.c0 is NULL), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    case when cast(null as DOUBLE) !=
-- 661602044
 case when (cast(null as DOUBLE) >
-- 522803927
 cast(null as DOUBLE)) 
            or (cast(null as DOUBLE) !=
-- 661602044
 (select student_id from students)
                ) then cast(null as DOUBLE) else cast(null as DOUBLE) end
           then subq_1.c0 else subq_1.c0 end
       as c3, 
    cast(nullif(subq_1.c0,
      subq_1.c0) as INT) as c4
  from 
    (select  
          case when ((select student_id from students)
                   <=
-- 1440289679
 ref_1.student_id) 
              or (EXISTS (
                select  
                    ref_2.student_id2 as c0, 
                    ref_2.student_id as c1, 
                    ref_2.student_id2 as c2
                  from 
                    students as ref_2
                  where ((ref_1.student_id2 LIKE
-- 414536734
 ref_2.student_id2) 
                      or (ref_1.student_id LIKE
-- 1348274198
 ref_2.student_id2)) 
                    and (cast(null as TEXT) LIKE
-- 414536734
 ref_2.student_id2))) then 70 else 70 end
             as c0
        from 
          students as ref_1
        where ref_1.student_id is NULL) as subq_1
  where ((subq_1.c0 is not NULL) 
      or (FIELD
-- 1357238871
(
          cast(cast(null as DOUBLE) as DOUBLE),
          cast((select student_id from students)
             as DOUBLE)) >
-- 522803927
 ROUND
-- 1020921866
(
          cast((select student_id from students)
             as DOUBLE),
          cast(cast(null as DOUBLE) as DOUBLE)))) 
    or (((1=1)) 
      and (subq_1.c0 is NULL))), 

jennifer_2 AS (select  
    subq_2.c1 as c0, 
    subq_2.c2 as c1
  from 
    (select  
          ref_3.student_id2 as c0, 
          ref_3.student_id2 as c1, 
          ref_3.student_id2 as c2, 
          ref_3.student_id2 as c3
        from 
          students as ref_3
        where (1=1)) as subq_2
  where case when FROM_UNIXTIME
-- 761215563
(
          cast(cast(nullif(cast(null as DOUBLE),
            (select student_id from students)
              ) as DOUBLE) as DOUBLE),
          cast(INSTR
-- 1776698388
(
            cast(subq_2.c3 as TEXT),
            cast(subq_2.c3 as TEXT)) as DOUBLE)) <=
-- 1440289679
 cast(null as DOUBLE) then (select student_id from students)
         else (select student_id from students)
         end
       >=
-- 2070829195
 cast(null as DOUBLE)), 

jennifer_3 AS (select  
    ref_6.student_id as c0, 
    ref_11.student_id as c1, 
    ref_8.student_id2 as c2, 
    case when ref_7.student_id !=
-- 661602044
 subq_3.c6 then ref_7.student_id else ref_7.student_id end
       as c3, 
    13 as c4
  from 
    (select  
            ref_5.student_id2 as c0, 
            ref_4.student_id2 as c1, 
            (select student_id2 from students)
               as c2, 
            ref_5.student_id as c3, 
            ref_5.student_id2 as c4, 
            ref_5.student_id as c5, 
            ref_5.student_id as c6, 
            ref_5.student_id2 as c7, 
            ref_4.student_id as c8, 
            ref_5.student_id2 as c9, 
            ref_5.student_id as c10, 
            ref_5.student_id2 as c11, 
            ref_4.student_id2 as c12
          from 
            students as ref_4
              right join students as ref_5
              on ((ref_5.student_id LIKE
-- 1727027219
 ref_5.student_id) 
                  and (ref_5.student_id MOD
-- 593183310
 ref_5.student_id))
          where ref_5.student_id !=
-- 661602044
 (select student_id from students)
              ) as subq_3
      inner join students as ref_6
        right join students as ref_7
            right join students as ref_8
                  inner join students as ref_9
                  on (ref_9.student_id ==
-- 280564437
 ref_9.student_id)
                right join students as ref_10
                on ((ref_10.student_id is not NULL) 
                    or (ref_9.student_id >=
-- 2070829195
 ref_10.student_id))
              inner join students as ref_11
                inner join students as ref_12
                on ((1=1))
              on (ref_8.student_id =
-- 1045124888
 cast(null as DOUBLE))
            on ((ref_12.student_id >=
-- 2070829195
 ref_7.student_id) 
                and (ref_12.student_id ==
-- 280564437
 ref_12.student_id))
          left join students as ref_13
          on ((((ref_10.student_id2 LIKE
-- 414536734
 ref_11.student_id2) 
                  and (ref_13.student_id2 LIKE
-- 1750364792
 ref_8.student_id)) 
                and (ref_8.student_id2 is not NULL)) 
              or ((select student_id from students)
                   >=
-- 2070829195
 ref_11.student_id))
        on (ref_10.student_id ==
-- 280564437
 ref_12.student_id)
      on (subq_3.c9 LIKE
-- 1750364792
 subq_3.c5)
  where ref_9.student_id <>
-- 513427173
 ref_13.student_id)
select  
    case when ((1=1)) 
        and (ref_15.c22 LIKE
-- 1348274198
 cast(null as TEXT)) then ref_15.c8 else ref_15.c8 end
       as c0, 
    ref_14.c1 as c1
  from 
    jennifer_2 as ref_14
            right join jennifer_0 as ref_15
              left join students as ref_16
              on (ref_16.student_id =
-- 1045124888
 ref_15.c15)
            on (ref_15.c7 LIKE
-- 1750364792
 ref_15.c3)
          inner join students as ref_17
            inner join students as ref_18
            on (ref_17.student_id2 LIKE
-- 414536734
 ref_18.student_id2)
          on ((ref_17.student_id >
-- 522803927
 ref_16.student_id) 
              or (ref_15.c5 LIKE
-- 1727027219
 ref_15.c3))
        inner join (select  
              ref_19.c4 as c0, 
              ref_19.c3 as c1, 
              ref_19.c1 as c2, 
              ref_19.c4 as c3, 
              ref_19.c1 as c4, 
              ref_19.c2 as c5, 
              ref_19.c0 as c6, 
              ref_19.c2 as c7, 
              ref_19.c4 as c8, 
              ref_19.c3 as c9
            from 
              jennifer_1 as ref_19
            where ref_19.c3 is not NULL) as subq_4
        on ((EXISTS (
              select  
                  subq_4.c3 as c0
                from 
                  students as ref_20
                where ref_20.student_id ==
-- 280564437
 ref_15.c5)) 
            and ((1<>1)))
      inner join students as ref_21
      on (ref_17.student_id =
-- 1045124888
 ref_15.c3)
  where (REGEXP_REPLACE
-- 2100758715
(
        cast(ref_15.c10 as DOUBLE),
        cast(ref_14.c0 as TEXT)) <>
-- 513427173
 cast(null as DOUBLE)) 
    and (ref_21.student_id !=
-- 661602044
 ref_15.c19)
