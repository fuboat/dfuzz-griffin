WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0
  from 
    (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id2 as c1, 
          REGEXP_SUBSTR
-- 625288549
(
            cast(ref_1.student_id as DOUBLE),
            cast(ref_0.student_id2 as TEXT)) as c2, 
          ref_1.student_id2 as c3
        from 
          students as ref_0
            inner join students as ref_1
            on ((((ref_1.student_id LIKE
-- 1827946632
 ref_0.student_id) 
                    and ((1=1))) 
                  or (cast(null as DOUBLE) LIKE
-- 1827946632
 ref_1.student_id)) 
                and (cast(null as DOUBLE) LIKE
-- 610645107
 ref_0.student_id2))
        where ref_0.student_id is NULL) as subq_0
  where (select student_id from students)
       LIKE
-- 610645107
 (select student_id2 from students)
      ), 

jennifer_1 AS (select  
    subq_2.c1 as c0, 
    subq_2.c1 as c1, 
    subq_2.c1 as c2, 
    (select student_id from students)
       as c3, 
    subq_2.c0 as c4, 
    case when EXISTS (
        select  
            ref_6.student_id as c0, 
            subq_2.c1 as c1, 
            ref_6.student_id2 as c2, 
            ref_6.student_id2 as c3, 
            ref_6.student_id2 as c4, 
            subq_2.c1 as c5, 
            subq_2.c1 as c6, 
            subq_2.c0 as c7, 
            ref_6.student_id as c8, 
            subq_2.c0 as c9, 
            subq_2.c1 as c10, 
            subq_2.c1 as c11, 
            ref_6.student_id as c12, 
            ref_6.student_id as c13
          from 
            students as ref_6
          where subq_2.c0 is not NULL) then subq_2.c0 else subq_2.c0 end
       as c5, 
    subq_2.c1 as c6, 
    subq_2.c0 as c7, 
    88 as c8, 
    case when (select student_id2 from students)
           LIKE
-- 656184096
 subq_2.c1 then subq_2.c0 else subq_2.c0 end
       as c9, 
    case when EXISTS (
        select  
            subq_2.c1 as c0, 
            subq_2.c0 as c1
          from 
            students as ref_7
              left join students as ref_8
                inner join students as ref_9
                on (((ref_8.student_id <
-- 891528784
 ref_8.student_id) 
                      or (((((1<>1)) 
                            and ((((ref_9.student_id ==
-- 158535326
 subq_2.c1) 
                                  or (ref_8.student_id <>
-- 1026201114
 ref_8.student_id)) 
                                or (ref_8.student_id2 is NULL)) 
                              and ((ref_9.student_id !=
-- 757950880
 subq_2.c1) 
                                or ((ref_8.student_id =
-- 47830643
 subq_2.c1) 
                                  and (((subq_2.c1 MOD
-- 1405097218
 ref_9.student_id) 
                                      and ((1<>1))) 
                                    and (ref_9.student_id LIKE
-- 1827946632
 subq_2.c1)))))) 
                          or (ref_8.student_id ==
-- 158535326
 ref_9.student_id)) 
                        or (ref_8.student_id <=
-- 2087770711
 ref_9.student_id))) 
                    and ((1=1)))
              on (EXISTS (
                  select  
                      (select student_id2 from students)
                         as c0, 
                      ref_9.student_id as c1
                    from 
                      students as ref_10
                    where ref_8.student_id MOD
-- 1405097218
 ref_9.student_id))
          where ref_9.student_id <>
-- 1026201114
 ref_7.student_id) then subq_2.c1 else subq_2.c1 end
       as c10
  from 
    (select  
          65 as c0, 
          case when EXISTS (
              select  
                  (select student_id2 from students)
                     as c0
                from 
                  students as ref_4
                where ref_4.student_id LIKE
-- 610645107
 ref_4.student_id2) then subq_1.c0 else subq_1.c0 end
             as c1
        from 
          (select  
                (select student_id from students)
                   as c0, 
                ref_2.student_id as c1, 
                ref_2.student_id as c2
              from 
                students as ref_2
              where (EXISTS (
                  select  
                      99 as c0, 
                      ref_3.student_id2 as c1, 
                      ref_2.student_id as c2, 
                      ref_2.student_id2 as c3, 
                      ref_2.student_id as c4, 
                      ref_3.student_id as c5, 
                      (select student_id from students)
                         as c6, 
                      ref_2.student_id as c7, 
                      ref_2.student_id2 as c8
                    from 
                      students as ref_3
                    where ref_2.student_id <>
-- 1026201114
 ref_2.student_id)) 
                or (ref_2.student_id LIKE
-- 610645107
 ref_2.student_id2)) as subq_1
        where EXISTS (
          select  
              ref_5.student_id as c0, 
              ref_5.student_id as c1, 
              ref_5.student_id as c2
            from 
              students as ref_5
            where subq_1.c1 >
-- 976668784
 subq_1.c0)) as subq_2
  where cast(nullif(case when subq_2.c1 !=
-- 757950880
 subq_2.c1 then cast(null as TEXT) else cast(null as TEXT) end
        ,
      CONCAT
-- 2104001379
(
        cast(subq_2.c1 as DOUBLE),
        cast(subq_2.c1 as DOUBLE))) as TEXT) LIKE
-- 1255251761
 REVERSE
-- 76982346
(
      cast(subq_2.c1 as DOUBLE))), 

jennifer_2 AS (select  
    ref_12.student_id as c0, 
    ref_12.student_id as c1, 
    ref_13.student_id as c2, 
    ref_13.student_id as c3, 
    ref_12.student_id as c4, 
    (select student_id from students)
       as c5, 
    ref_13.student_id as c6, 
    ref_12.student_id2 as c7, 
    ref_13.student_id as c8
  from 
    students as ref_12
      left join students as ref_13
      on (ref_12.student_id >
-- 976668784
 ref_13.student_id)
  where ref_13.student_id is not NULL)
select  
    subq_4.c2 as c0
  from 
    (select  
          subq_3.c5 as c0, 
          subq_3.c4 as c1, 
          subq_3.c5 as c2, 
          subq_3.c3 as c3, 
          subq_3.c2 as c4
        from 
          (select  
                ref_14.c4 as c0, 
                ref_14.c8 as c1, 
                ref_14.c10 as c2, 
                ref_14.c7 as c3, 
                ref_14.c4 as c4, 
                ref_14.c1 as c5, 
                ref_14.c0 as c6, 
                ref_14.c5 as c7
              from 
                jennifer_1 as ref_14
              where ref_14.c0 =
-- 47830643
 ref_14.c10) as subq_3
        where cast(null as DOUBLE) <
-- 891528784
 subq_3.c6) as subq_4
  where (((((subq_4.c4 <=
-- 2087770711
 subq_4.c0) 
            and (subq_4.c2 =
-- 47830643
 cast(null as DOUBLE))) 
          or (subq_4.c2 >=
-- 1991241042
 (select student_id from students)
              )) 
        or (subq_4.c4 <>
-- 1026201114
 subq_4.c0)) 
      or ((subq_4.c2 <>
-- 1026201114
 subq_4.c4) 
        or (EXISTS (
          select  
              subq_4.c0 as c0
            from 
              jennifer_1 as ref_15
            where (ref_15.c10 <
-- 891528784
 subq_4.c2) 
              and (ref_15.c0 >
-- 976668784
 ref_15.c6))))) 
    or ((1=1))
