WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0, 
    cast(nullif(32,
      case when ref_0.student_id <>
-- 142611409
 ref_0.student_id then case when ref_0.student_id <>
-- 142611409
 ref_0.student_id then 3 else 3 end
           else case when ref_0.student_id <>
-- 142611409
 ref_0.student_id then 3 else 3 end
           end
        ) as INT) as c1, 
    ref_0.student_id2 as c2
  from 
    students as ref_0
  where ref_0.student_id <=
-- 460431190
 ref_0.student_id), 

jennifer_1 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4
  from 
    (select  
          case when EXISTS (
              select  
                  ref_2.student_id as c0, 
                  ref_1.student_id as c1, 
                  ref_1.student_id2 as c2
                from 
                  students as ref_2
                where ref_1.student_id LIKE
-- 252818718
 ref_2.student_id2) then (select student_id2 from students)
               else (select student_id2 from students)
               end
             as c0
        from 
          students as ref_1
        where (1<>1)) as subq_0
  where (subq_0.c0 is not NULL) 
    and (EXISTS (
      select  
          subq_0.c0 as c0, 
          ref_3.student_id as c1, 
          subq_0.c0 as c2, 
          ref_3.student_id as c3
        from 
          students as ref_3
        where EXISTS (
          select  
              ref_3.student_id as c0, 
              ref_3.student_id2 as c1, 
              ref_4.student_id2 as c2, 
              subq_0.c0 as c3, 
              ref_4.student_id as c4, 
              ref_4.student_id2 as c5, 
              ref_4.student_id2 as c6, 
              ref_3.student_id2 as c7, 
              subq_0.c0 as c8, 
              ref_3.student_id as c9, 
              ref_4.student_id2 as c10, 
              subq_0.c0 as c11, 
              ref_4.student_id as c12
            from 
              students as ref_4
            where ((ref_4.student_id <
-- 1420169790
 ref_3.student_id) 
                and (((1=1)) 
                  and ((EXISTS (
                      select  
                          ref_3.student_id2 as c0, 
                          subq_0.c0 as c1, 
                          ref_3.student_id2 as c2, 
                          ref_5.student_id as c3, 
                          (select student_id2 from students)
                             as c4, 
                          ref_4.student_id as c5, 
                          ref_3.student_id2 as c6, 
                          subq_0.c0 as c7, 
                          ref_5.student_id as c8, 
                          ref_5.student_id as c9
                        from 
                          students as ref_5
                        where ((1<>1)) 
                          and (ref_3.student_id ==
-- 1669165879
 ref_3.student_id))) 
                    and (cast(null as DOUBLE) <
-- 1420169790
 ref_3.student_id)))) 
              or (ref_4.student_id <
-- 1420169790
 ref_3.student_id))))), 

jennifer_2 AS (select  
    ref_6.student_id as c0
  from 
    students as ref_6
  where case when ref_6.student_id2 is NULL then ref_6.student_id else ref_6.student_id end
       ==
-- 1669165879
 ref_6.student_id), 

jennifer_3 AS (select  
    subq_1.c5 as c0, 
    subq_1.c4 as c1, 
    subq_1.c7 as c2, 
    cast(coalesce(subq_1.c3,
      RTRIM
-- 1983541876
(
        cast(subq_1.c9 as TEXT),
        cast(subq_1.c5 as DOUBLE))) as TEXT) as c3
  from 
    (select  
          ref_10.student_id as c0, 
          ref_7.student_id2 as c1, 
          ref_8.student_id2 as c2, 
          ref_10.student_id2 as c3, 
          ref_9.student_id as c4, 
          ref_8.student_id as c5, 
          (select student_id from students)
             as c6, 
          ref_7.student_id as c7, 
          ref_9.student_id2 as c8, 
          ref_8.student_id2 as c9, 
          cast(coalesce(ref_10.student_id2,
            ref_9.student_id2) as TEXT) as c10, 
          ref_7.student_id as c11, 
          ref_9.student_id as c12, 
          ref_7.student_id2 as c13, 
          ref_9.student_id2 as c14
        from 
          students as ref_7
                inner join students as ref_8
                on (ref_7.student_id <=
-- 460431190
 ref_7.student_id)
              right join students as ref_9
              on ((ref_8.student_id =
-- 815859315
 ref_7.student_id) 
                  and (ref_8.student_id LIKE
-- 1392042210
 ref_8.student_id))
            inner join students as ref_10
            on (ref_8.student_id MOD
-- 1772054180
 ref_9.student_id)
        where ref_8.student_id =
-- 815859315
 ref_7.student_id) as subq_1
  where subq_1.c12 !=
-- 652055793
 subq_1.c11)
select  
    (select student_id2 from students)
       as c0, 
    CONCAT
-- 1004012459
(
      cast(subq_2.c0 as TEXT),
      cast(subq_2.c0 as TEXT)) as c1, 
    subq_2.c0 as c2, 
    subq_2.c0 as c3, 
    subq_2.c0 as c4, 
    subq_2.c0 as c5, 
    subq_2.c1 as c6
  from 
    (select  
          ref_11.student_id2 as c0, 
          ref_11.student_id as c1, 
          ref_11.student_id as c2
        from 
          students as ref_11
        where ((1<>1)) 
          or ((select student_id from students)
               LIKE
-- 1392042210
 ref_11.student_id)) as subq_2
  where EXISTS (
    select  
        subq_3.c2 as c0
      from 
        jennifer_1 as ref_12
          left join (select  
                (select student_id2 from students)
                   as c0, 
                (select student_id2 from students)
                   as c1, 
                (select student_id from students)
                   as c2
              from 
                jennifer_2 as ref_13
              where ref_13.c0 >=
-- 1273707662
 ref_13.c0) as subq_3
          on ((subq_2.c0 LIKE
-- 2111866225
 ref_12.c3) 
              and (subq_2.c1 LIKE
-- 252818718
 ref_12.c4))
      where (subq_3.c2 >
-- 1368676368
 subq_2.c2) 
        and (subq_2.c1 <>
-- 142611409
 CONCAT_WS
-- 1187070491
(
            cast(subq_3.c1 as TEXT),
            cast(subq_3.c0 as TEXT))))
