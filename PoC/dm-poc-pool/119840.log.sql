WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    subq_0.c0 as c6, 
    subq_0.c0 as c7, 
    subq_0.c0 as c8, 
    subq_0.c0 as c9, 
    subq_0.c0 as c10, 
    subq_0.c0 as c11, 
    subq_0.c0 as c12, 
    subq_0.c0 as c13, 
    subq_0.c0 as c14, 
    subq_0.c0 as c15, 
    subq_0.c0 as c16, 
    subq_0.c0 as c17, 
    cast(coalesce(subq_0.c0,
      subq_0.c0) as DOUBLE) as c18, 
    subq_0.c0 as c19
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_1.student_id2 as c0, 
                    ref_0.student_id2 as c1, 
                    (select student_id from students)
                       as c2
                  from 
                    students as ref_3
                  where (((ref_0.student_id >=
-- 1991241042
 (select student_id from students)
                            ) 
                        and (((ref_0.student_id <
-- 891528784
 (select student_id from students)
                                ) 
                            and (EXISTS (
                              select  
                                  ref_1.student_id2 as c0
                                from 
                                  students as ref_4
                                where ref_3.student_id =
-- 47830643
 ref_3.student_id))) 
                          or ((select student_id from students)
                               LIKE
-- 610645107
 ref_0.student_id2))) 
                      and (((((ref_1.student_id !=
-- 757950880
 ref_0.student_id) 
                              or ((ref_0.student_id !=
-- 757950880
 ref_0.student_id) 
                                or (ref_0.student_id2 LIKE
-- 656184096
 ref_3.student_id))) 
                            or (ref_3.student_id >=
-- 1991241042
 ref_0.student_id)) 
                          and (ref_3.student_id2 LIKE
-- 656184096
 ref_3.student_id)) 
                        or (ref_3.student_id <
-- 891528784
 ref_1.student_id))) 
                    and (ref_0.student_id <>
-- 1026201114
 ref_1.student_id))) 
              and (ref_0.student_id2 is not NULL) then ref_1.student_id else ref_1.student_id end
             as c0
        from 
          students as ref_0
            inner join students as ref_1
            on (EXISTS (
                select  
                    ref_0.student_id as c0, 
                    ref_0.student_id2 as c1, 
                    ref_2.student_id2 as c2, 
                    ref_2.student_id as c3, 
                    ref_1.student_id as c4, 
                    ref_1.student_id as c5, 
                    ref_2.student_id as c6, 
                    ref_2.student_id as c7, 
                    ref_1.student_id2 as c8, 
                    (select student_id from students)
                       as c9
                  from 
                    students as ref_2
                  where (1=1)))
        where (select student_id from students)
             >=
-- 1991241042
 ref_1.student_id) as subq_0
  where (EXISTS (
      select  
          ref_5.student_id as c0, 
          ref_5.student_id as c1, 
          ref_5.student_id2 as c2, 
          subq_0.c0 as c3, 
          cast(coalesce(ref_5.student_id,
            subq_0.c0) as DOUBLE) as c4, 
          ref_5.student_id as c5
        from 
          students as ref_5
        where (1<>1))) 
    or ((select student_id2 from students)
         LIKE
-- 656184096
 subq_0.c0)), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    (select student_id from students)
       as c2, 
    case when (1<>1) then subq_1.c0 else subq_1.c0 end
       as c3
  from 
    (select  
          ref_6.student_id2 as c0
        from 
          students as ref_6
            inner join students as ref_7
            on ((ref_6.student_id MOD
-- 1405097218
 ref_7.student_id) 
                and (ref_7.student_id2 is not NULL))
        where case when ref_7.student_id2 is not NULL then ref_7.student_id else ref_7.student_id end
             MOD
-- 1405097218
 ref_6.student_id) as subq_1
  where ROUND
-- 263707074
(
      cast(subq_1.c0 as TEXT),
      cast(cast(nullif(cast(null as DOUBLE),
        GREATEST
-- 186125413
(
          cast((select student_id from students)
             as DOUBLE),
          cast(ISNULL
-- 903633726
(
            cast(subq_1.c0 as TEXT)) as DOUBLE))) as DOUBLE) as DOUBLE)) MOD
-- 1405097218
 case when (select student_id from students)
           !=
-- 757950880
 case when subq_1.c0 LIKE
-- 1255251761
 subq_1.c0 then cast(coalesce((select student_id from students)
              ,
            cast(null as DOUBLE)) as DOUBLE) else cast(coalesce((select student_id from students)
              ,
            cast(null as DOUBLE)) as DOUBLE) end
           then cast(coalesce((select student_id from students)
          ,
        cast(null as DOUBLE)) as DOUBLE) else cast(coalesce((select student_id from students)
          ,
        cast(null as DOUBLE)) as DOUBLE) end
      ), 

jennifer_2 AS (select  
    subq_2.c4 as c0, 
    subq_2.c2 as c1, 
    cast(coalesce(subq_2.c5,
      CONCAT_WS
-- 1718500113
(
        cast(case when subq_2.c4 LIKE
-- 1255251761
 subq_2.c4 then subq_2.c2 else subq_2.c2 end
           as TEXT),
        cast((select student_id from students)
           as DOUBLE))) as TEXT) as c2, 
    case when subq_2.c0 is not NULL then ROUND
-- 896172326
(
        cast(REGEXP_SUBSTR
-- 1434895504
(
          cast(subq_2.c2 as TEXT),
          cast(subq_2.c0 as DOUBLE)) as TEXT),
        cast(subq_2.c7 as TEXT)) else ROUND
-- 896172326
(
        cast(REGEXP_SUBSTR
-- 1434895504
(
          cast(subq_2.c2 as TEXT),
          cast(subq_2.c0 as DOUBLE)) as TEXT),
        cast(subq_2.c7 as TEXT)) end
       as c3, 
    subq_2.c5 as c4, 
    subq_2.c0 as c5, 
    subq_2.c5 as c6, 
    subq_2.c4 as c7, 
    subq_2.c2 as c8, 
    subq_2.c3 as c9, 
    subq_2.c5 as c10
  from 
    (select  
          case when cast(null as TEXT) LIKE
-- 1255251761
 ref_12.student_id2 then ref_11.student_id else ref_11.student_id end
             as c0, 
          ref_9.student_id as c1, 
          ref_11.student_id2 as c2, 
          ref_8.student_id as c3, 
          ref_10.student_id2 as c4, 
          ref_11.student_id2 as c5, 
          ref_12.student_id as c6, 
          ref_8.student_id2 as c7, 
          ref_9.student_id as c8
        from 
          students as ref_8
                inner join students as ref_9
                on (ref_9.student_id LIKE
-- 610645107
 ref_8.student_id2)
              inner join students as ref_10
                inner join students as ref_11
                on ((1<>1))
              on (ref_8.student_id =
-- 47830643
 ref_10.student_id)
            right join students as ref_12
            on (ref_12.student_id <>
-- 1026201114
 ref_8.student_id)
        where (ref_11.student_id >
-- 976668784
 ref_10.student_id) 
          or (ref_10.student_id LIKE
-- 610645107
 ref_10.student_id2)) as subq_2
  where (subq_2.c5 LIKE
-- 1255251761
 subq_2.c2) 
    or (subq_2.c4 LIKE
-- 656184096
 cast(null as DOUBLE)))
select  
    subq_3.c4 as c0
  from 
    (select  
            ref_13.student_id2 as c0, 
            ref_13.student_id2 as c1, 
            ref_13.student_id2 as c2, 
            ref_13.student_id as c3, 
            ref_13.student_id2 as c4, 
            ref_13.student_id as c5
          from 
            students as ref_13
          where ref_13.student_id LIKE
-- 610645107
 ref_13.student_id2) as subq_3
      inner join jennifer_0 as ref_14
      on (ref_14.c17 ==
-- 158535326
 subq_3.c5)
  where ref_14.c7 <
-- 891528784
 ref_14.c10
