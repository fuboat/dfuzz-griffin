WITH 
jennifer_0 AS (select  
    ref_4.student_id2 as c0, 
    ref_4.student_id2 as c1, 
    ref_2.student_id as c2, 
    ref_0.student_id2 as c3
  from 
    students as ref_0
          inner join students as ref_1
          on ((1=1))
        inner join students as ref_2
        on ((1<>1))
      inner join (select  
              (select student_id2 from students)
                 as c0, 
              ref_3.student_id as c1
            from 
              students as ref_3
            where ref_3.student_id is not NULL) as subq_0
        inner join students as ref_4
        on (ref_4.student_id2 is NULL)
      on (subq_0.c1 ==
-- 158535326
 ref_4.student_id)
  where ((subq_0.c1 <=
-- 2087770711
 ref_2.student_id) 
      and (ref_1.student_id2 LIKE
-- 1255251761
 ref_1.student_id2)) 
    and (ref_0.student_id2 is not NULL)), 

jennifer_1 AS (select  
    subq_1.c3 as c0, 
    11 as c1, 
    subq_1.c12 as c2, 
    subq_1.c5 as c3, 
    55 as c4, 
    subq_1.c10 as c5, 
    case when subq_1.c0 >=
-- 1991241042
 subq_1.c0 then subq_1.c1 else subq_1.c1 end
       as c6
  from 
    (select  
          ref_5.student_id as c0, 
          ref_5.student_id2 as c1, 
          ref_5.student_id as c2, 
          ref_5.student_id2 as c3, 
          ref_5.student_id2 as c4, 
          ref_5.student_id as c5, 
          ref_5.student_id2 as c6, 
          CONCAT_WS
-- 1092771206
(
            cast(ref_5.student_id as DOUBLE),
            cast(ref_5.student_id2 as TEXT)) as c7, 
          ref_5.student_id2 as c8, 
          ref_5.student_id2 as c9, 
          ref_5.student_id2 as c10, 
          83 as c11, 
          case when EXISTS (
              select  
                  ref_5.student_id2 as c0, 
                  ref_5.student_id2 as c1, 
                  ref_6.student_id2 as c2, 
                  ref_6.student_id2 as c3, 
                  ref_6.student_id as c4, 
                  ref_6.student_id2 as c5, 
                  ref_6.student_id as c6, 
                  ref_5.student_id as c7, 
                  ref_5.student_id2 as c8, 
                  ref_6.student_id as c9, 
                  (select student_id from students)
                     as c10, 
                  ref_6.student_id2 as c11, 
                  ref_5.student_id2 as c12, 
                  ref_5.student_id as c13, 
                  ref_6.student_id2 as c14, 
                  ref_6.student_id as c15, 
                  ref_5.student_id as c16, 
                  43 as c17, 
                  ref_5.student_id2 as c18, 
                  ref_6.student_id2 as c19, 
                  ref_5.student_id2 as c20, 
                  ref_5.student_id2 as c21, 
                  ref_5.student_id2 as c22
                from 
                  students as ref_6
                where (((((ref_6.student_id LIKE
-- 1827946632
 ref_5.student_id) 
                          or ((1=1))) 
                        or (ref_5.student_id <
-- 891528784
 ref_5.student_id)) 
                      and ((((select student_id2 from students)
                               is NULL) 
                          or (ref_5.student_id <
-- 891528784
 ref_6.student_id)) 
                        or ((ref_6.student_id LIKE
-- 610645107
 ref_6.student_id2) 
                          or (ref_6.student_id LIKE
-- 610645107
 ref_6.student_id2)))) 
                    or (ref_6.student_id2 LIKE
-- 656184096
 ref_6.student_id)) 
                  and ((ref_6.student_id <=
-- 2087770711
 ref_5.student_id) 
                    or (ref_6.student_id <
-- 891528784
 (select student_id from students)
                        ))) then ref_5.student_id else ref_5.student_id end
             as c12, 
          ref_5.student_id as c13
        from 
          students as ref_5
        where cast(null as DOUBLE) LIKE
-- 1827946632
 ref_5.student_id) as subq_1
  where EXISTS (
    select  
        (select student_id from students)
           as c0
      from 
        students as ref_7
          inner join students as ref_8
          on (subq_1.c13 >
-- 976668784
 subq_1.c12)
      where subq_1.c12 ==
-- 158535326
 ref_8.student_id))
select  
    case when subq_3.c4 >
-- 976668784
 cast(coalesce(subq_3.c3,
          subq_3.c11) as DOUBLE) then subq_3.c6 else subq_3.c6 end
       as c0, 
    IDENT_INCR
-- 1323199267
(
      cast((select student_id2 from students)
         as TEXT)) as c1, 
    subq_3.c8 as c2
  from 
    (select  
          subq_2.c1 as c0, 
          subq_2.c1 as c1, 
          subq_2.c2 as c2, 
          subq_2.c1 as c3, 
          subq_2.c1 as c4, 
          subq_2.c0 as c5, 
          subq_2.c2 as c6, 
          subq_2.c1 as c7, 
          subq_2.c0 as c8, 
          subq_2.c1 as c9, 
          82 as c10, 
          subq_2.c0 as c11, 
          case when subq_2.c1 MOD
-- 1405097218
 subq_2.c1 then subq_2.c2 else subq_2.c2 end
             as c12, 
          subq_2.c2 as c13, 
          subq_2.c2 as c14
        from 
          (select  
                ref_9.student_id as c0, 
                ref_9.student_id as c1, 
                ref_9.student_id as c2
              from 
                students as ref_9
              where ref_9.student_id MOD
-- 1405097218
 ref_9.student_id) as subq_2
        where EXISTS (
          select  
              ref_10.student_id as c0, 
              ref_10.student_id as c1, 
              (select student_id from students)
                 as c2, 
              ref_10.student_id2 as c3, 
              subq_2.c2 as c4, 
              ref_10.student_id2 as c5, 
              subq_2.c2 as c6, 
              subq_2.c0 as c7
            from 
              students as ref_10
            where cast(null as DOUBLE) <
-- 891528784
 subq_2.c1)) as subq_3
  where EXISTS (
    select  
        ref_11.c0 as c0, 
        subq_3.c11 as c1, 
        subq_3.c2 as c2, 
        subq_3.c0 as c3, 
        ref_11.c5 as c4, 
        50 as c5
      from 
        jennifer_1 as ref_11
      where (1<>1))
