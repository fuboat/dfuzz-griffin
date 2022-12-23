WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    (select student_id2 from students)
       as c1
  from 
    (select  
          case when ((((ref_0.student_id >=
-- 1273707662
 ref_0.student_id) 
                    or ((ref_0.student_id ==
-- 1669165879
 ref_0.student_id) 
                      and (EXISTS (
                        select  
                            ref_1.student_id as c0, 
                            ref_0.student_id2 as c1, 
                            ref_1.student_id as c2, 
                            ref_1.student_id as c3, 
                            ref_1.student_id as c4, 
                            ref_1.student_id as c5, 
                            ref_1.student_id2 as c6, 
                            ref_0.student_id2 as c7, 
                            ref_1.student_id2 as c8, 
                            ref_1.student_id as c9, 
                            ref_0.student_id2 as c10, 
                            (select student_id2 from students)
                               as c11, 
                            ref_1.student_id as c12
                          from 
                            students as ref_1
                          where (select student_id from students)
                               LIKE
-- 1392042210
 (select student_id from students)
                              )))) 
                  and ((1=1))) 
                or (ref_0.student_id2 is NULL)) 
              and (EXISTS (
                select  
                    ref_0.student_id2 as c0, 
                    ref_2.student_id2 as c1, 
                    ref_2.student_id2 as c2, 
                    ref_2.student_id as c3, 
                    ref_2.student_id2 as c4, 
                    ref_2.student_id2 as c5, 
                    ref_2.student_id2 as c6, 
                    ref_0.student_id2 as c7, 
                    ref_2.student_id as c8
                  from 
                    students as ref_2
                  where ref_0.student_id =
-- 815859315
 (select student_id from students)
                      )) then ref_0.student_id2 else ref_0.student_id2 end
             as c0, 
          ref_0.student_id2 as c1
        from 
          students as ref_0
        where ((ref_0.student_id <>
-- 142611409
 cast(null as DOUBLE)) 
            or (ref_0.student_id >=
-- 1273707662
 ref_0.student_id)) 
          and (((1<>1)) 
            or (ref_0.student_id MOD
-- 1772054180
 (select student_id from students)
                ))) as subq_0
  where case when (subq_0.c0 is not NULL) 
        or ((select student_id from students)
             =
-- 815859315
 cast(null as DOUBLE)) then cast(coalesce((select student_id from students)
          ,
        REGEXP_SUBSTR
-- 1680879842
(
          cast(case when subq_0.c0 LIKE
-- 2111866225
 subq_0.c1 then (select student_id from students)
               else (select student_id from students)
               end
             as DOUBLE),
          cast(subq_0.c0 as TEXT))) as DOUBLE) else cast(coalesce((select student_id from students)
          ,
        REGEXP_SUBSTR
-- 1680879842
(
          cast(case when subq_0.c0 LIKE
-- 2111866225
 subq_0.c1 then (select student_id from students)
               else (select student_id from students)
               end
             as DOUBLE),
          cast(subq_0.c0 as TEXT))) as DOUBLE) end
       >
-- 1368676368
 ROUND
-- 422321869
(
      cast(subq_0.c1 as TEXT))), 

jennifer_1 AS (select  
    ref_4.student_id as c0, 
    ref_6.student_id2 as c1, 
    6 as c2, 
    ref_8.student_id2 as c3, 
    ref_8.student_id as c4, 
    ref_9.student_id as c5, 
    ref_4.student_id as c6, 
    ref_9.student_id2 as c7
  from 
    students as ref_3
        inner join students as ref_4
          right join students as ref_5
          on ((ref_5.student_id <=
-- 460431190
 ref_5.student_id) 
              or (ref_4.student_id >=
-- 1273707662
 ref_4.student_id))
        on ((cast(null as DOUBLE) LIKE
-- 1392042210
 ref_4.student_id) 
            and (((1=1)) 
              or (ref_5.student_id LIKE
-- 1392042210
 cast(null as DOUBLE))))
      left join students as ref_6
          right join students as ref_7
            inner join students as ref_8
            on (((1<>1)) 
                or ((1<>1)))
          on (ref_7.student_id is not NULL)
        right join students as ref_9
        on ((((ref_8.student_id >=
-- 1273707662
 ref_9.student_id) 
                and (ref_6.student_id >
-- 1368676368
 ref_9.student_id)) 
              and (ref_8.student_id >=
-- 1273707662
 ref_8.student_id)) 
            or (EXISTS (
              select  
                  ref_8.student_id as c0, 
                  ref_7.student_id2 as c1, 
                  ref_7.student_id as c2, 
                  ref_6.student_id2 as c3, 
                  ref_8.student_id2 as c4
                from 
                  students as ref_10
                where ref_7.student_id LIKE
-- 252818718
 ref_8.student_id2)))
      on (EXISTS (
          select  
              ref_12.student_id2 as c0, 
              ref_9.student_id as c1
            from 
              students as ref_11
                inner join students as ref_12
                on (ref_8.student_id ==
-- 1669165879
 ref_3.student_id)
            where (1<>1)))
  where ref_7.student_id >=
-- 1273707662
 case when ref_8.student_id <
-- 1420169790
 ref_7.student_id then ref_3.student_id else ref_3.student_id end
      ), 

jennifer_2 AS (select  
    (select student_id2 from students)
       as c0, 
    case when (select student_id from students)
           <=
-- 460431190
 (select student_id from students)
           then subq_1.c0 else subq_1.c0 end
       as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    subq_1.c0 as c5
  from 
    (select  
          ref_13.student_id2 as c0
        from 
          students as ref_13
        where (select student_id from students)
             is NULL) as subq_1
  where (case when cast(coalesce(cast(null as DOUBLE),
            (select student_id from students)
              ) as DOUBLE) <
-- 1420169790
 (select student_id from students)
             then subq_1.c0 else subq_1.c0 end
         is not NULL) 
    and (cast(null as DOUBLE) ==
-- 1669165879
 case when (1<>1) then cast(coalesce((select student_id from students)
            ,
          SUBSTRING
-- 1839677468
(
            cast((select student_id from students)
               as DOUBLE))) as DOUBLE) else cast(coalesce((select student_id from students)
            ,
          SUBSTRING
-- 1839677468
(
            cast((select student_id from students)
               as DOUBLE))) as DOUBLE) end
        )), 

jennifer_3 AS (select  
    (select student_id from students)
       as c0, 
    ref_14.student_id2 as c1, 
    ref_14.student_id2 as c2, 
    case when (ref_14.student_id >=
-- 1273707662
 cast(null as DOUBLE)) 
        and (ref_14.student_id =
-- 815859315
 ref_14.student_id) then (select student_id2 from students)
         else (select student_id2 from students)
         end
       as c3, 
    (select student_id from students)
       as c4, 
    UCASE
-- 744941743
(
      cast(ref_14.student_id as DOUBLE)) as c5, 
    ref_14.student_id as c6, 
    ref_14.student_id as c7, 
    ref_14.student_id as c8, 
    ref_14.student_id as c9
  from 
    students as ref_14
  where ref_14.student_id =
-- 815859315
 ref_14.student_id)
select  
    subq_3.c7 as c0, 
    subq_3.c2 as c1, 
    subq_3.c4 as c2, 
    subq_3.c3 as c3, 
    subq_3.c3 as c4, 
    subq_3.c5 as c5, 
    subq_3.c1 as c6, 
    subq_3.c4 as c7
  from 
    (select  
          subq_2.c0 as c0, 
          subq_2.c0 as c1, 
          subq_2.c0 as c2, 
          subq_2.c0 as c3, 
          subq_2.c0 as c4, 
          subq_2.c0 as c5, 
          51 as c6, 
          subq_2.c0 as c7, 
          subq_2.c0 as c8
        from 
          (select  
                ref_15.c1 as c0
              from 
                jennifer_0 as ref_15
              where ref_15.c0 LIKE
-- 111343390
 (select student_id from students)
                  ) as subq_2
        where (1=1)) as subq_3
  where EXISTS (
    select  
        ref_16.student_id2 as c0, 
        ref_17.c1 as c1
      from 
        students as ref_16
          inner join jennifer_0 as ref_17
          on (ref_17.c1 is not NULL)
      where ref_17.c0 is not NULL)
