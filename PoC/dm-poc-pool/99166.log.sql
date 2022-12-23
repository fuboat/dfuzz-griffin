WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c2 as c2, 
    subq_0.c0 as c3
  from 
    (select  
          ref_0.student_id as c0, 
          case when ((ref_0.student_id >=
-- 277228203
 ref_0.student_id) 
                and (EXISTS (
                  select  
                      ref_0.student_id as c0, 
                      ref_0.student_id2 as c1, 
                      ref_1.student_id2 as c2, 
                      ref_0.student_id as c3, 
                      ref_1.student_id2 as c4, 
                      (select student_id from students)
                         as c5, 
                      ref_0.student_id2 as c6, 
                      ref_0.student_id2 as c7, 
                      ref_0.student_id2 as c8, 
                      ref_0.student_id as c9, 
                      ref_1.student_id as c10, 
                      ref_1.student_id2 as c11, 
                      ref_1.student_id as c12, 
                      ref_0.student_id2 as c13, 
                      ref_1.student_id2 as c14, 
                      ref_1.student_id2 as c15, 
                      ref_1.student_id2 as c16, 
                      ref_0.student_id as c17, 
                      ref_1.student_id as c18
                    from 
                      students as ref_1
                    where ref_1.student_id LIKE
-- 73872212
 ref_0.student_id))) 
              and ((((1<>1)) 
                  or (EXISTS (
                    select  
                        ref_2.student_id as c0, 
                        ref_0.student_id as c1, 
                        ref_2.student_id2 as c2, 
                        ref_2.student_id as c3, 
                        ref_0.student_id2 as c4, 
                        ref_0.student_id as c5, 
                        ref_0.student_id2 as c6, 
                        ref_2.student_id as c7, 
                        ref_0.student_id as c8, 
                        ref_0.student_id as c9, 
                        ref_0.student_id2 as c10, 
                        ref_2.student_id2 as c11, 
                        ref_2.student_id as c12, 
                        ref_2.student_id as c13, 
                        ref_2.student_id2 as c14, 
                        ref_2.student_id as c15, 
                        ref_2.student_id2 as c16, 
                        ref_0.student_id2 as c17, 
                        ref_2.student_id2 as c18, 
                        ref_2.student_id2 as c19
                      from 
                        students as ref_2
                      where ref_2.student_id !=
-- 472915135
 ref_2.student_id))) 
                and (ref_0.student_id is not NULL)) then ref_0.student_id else ref_0.student_id end
             as c1, 
          56 as c2
        from 
          students as ref_0
        where ref_0.student_id =
-- 1414742854
 ref_0.student_id) as subq_0
  where subq_0.c1 <=
-- 34738304
 subq_0.c1), 

jennifer_1 AS (select  
    58 as c0, 
    ref_4.student_id as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    subq_1.c0 as c5, 
    24 as c6, 
    (select student_id from students)
       as c7, 
    ref_4.student_id2 as c8, 
    ROUND
-- 1623810840
(
      cast(ref_4.student_id2 as TEXT),
      cast(ref_4.student_id as DOUBLE)) as c9, 
    ref_4.student_id2 as c10, 
    subq_1.c0 as c11, 
    ref_4.student_id2 as c12, 
    ref_4.student_id as c13, 
    ref_4.student_id2 as c14, 
    ref_4.student_id2 as c15, 
    FROM_UNIXTIME
-- 1790148650
(
      cast(ref_4.student_id as DOUBLE),
      cast(ref_4.student_id2 as TEXT)) as c16, 
    91 as c17, 
    subq_1.c0 as c18, 
    (select student_id2 from students)
       as c19
  from 
    (select  
            ref_3.student_id as c0
          from 
            students as ref_3
          where cast(null as DOUBLE) =
-- 1414742854
 ref_3.student_id) as subq_1
      inner join students as ref_4
      on ((1<>1))
  where ref_4.student_id >
-- 820164213
 subq_1.c0)
select  
    ref_5.c5 as c0, 
    ref_5.c8 as c1, 
    ref_5.c0 as c2, 
    (select student_id from students)
       as c3, 
    subq_2.c0 as c4
  from 
    jennifer_1 as ref_5
      left join (select  
            ref_6.c11 as c0, 
            ref_6.c9 as c1, 
            ref_6.c7 as c2
          from 
            jennifer_1 as ref_6
          where EXISTS (
            select  
                ref_6.c11 as c0, 
                22 as c1, 
                ref_7.c14 as c2, 
                ref_6.c13 as c3, 
                (select student_id2 from students)
                   as c4, 
                ref_6.c11 as c5, 
                54 as c6, 
                (select student_id2 from students)
                   as c7, 
                (select student_id2 from students)
                   as c8, 
                ref_6.c14 as c9
              from 
                jennifer_1 as ref_7
              where (ref_7.c2 is not NULL) 
                or (ref_7.c14 LIKE
-- 1674199113
 ref_7.c13))) as subq_2
      on ((EXISTS (
            select  
                ref_5.c10 as c0, 
                ref_5.c19 as c1, 
                (select student_id2 from students)
                   as c2
              from 
                jennifer_0 as ref_8
              where ref_8.c2 is not NULL)) 
          or (((1=1)) 
            or ((subq_2.c0 >
-- 820164213
 ref_5.c11) 
              and (subq_2.c2 LIKE
-- 111991341
 ref_5.c14))))
  where (1<>1)
