WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    subq_0.c2 as c4, 
    subq_0.c2 as c5
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2
        from 
          students as ref_0
        where ref_0.student_id ==
-- 646346768
 ref_0.student_id) as subq_0
  where (subq_0.c0 is NULL) 
    and (subq_0.c2 <>
-- 1931875017
 subq_0.c2)), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    (select student_id from students)
       as c3, 
    cast(nullif(subq_1.c0,
      subq_1.c0) as DOUBLE) as c4, 
    subq_1.c0 as c5, 
    subq_1.c0 as c6, 
    subq_1.c0 as c7
  from 
    (select  
          case when EXISTS (
              select  
                  ref_2.student_id2 as c0, 
                  ref_1.student_id as c1, 
                  ref_1.student_id as c2, 
                  ref_4.student_id as c3, 
                  ref_2.student_id2 as c4, 
                  ref_4.student_id2 as c5, 
                  ref_3.student_id2 as c6, 
                  ref_2.student_id2 as c7, 
                  ref_4.student_id2 as c8
                from 
                  students as ref_4
                where ref_2.student_id LIKE
-- 890117155
 ref_3.student_id) then ref_3.student_id else ref_3.student_id end
             as c0
        from 
          students as ref_1
              inner join students as ref_2
              on (((select student_id from students)
                       is NULL) 
                  or (ref_2.student_id LIKE
-- 1870464947
 ref_1.student_id2))
            right join students as ref_3
            on ((ref_2.student_id LIKE
-- 1870464947
 ref_2.student_id2) 
                or (cast(null as DOUBLE) <=
-- 109987193
 ref_3.student_id))
        where EXISTS (
          select  
              ref_3.student_id2 as c0, 
              ref_3.student_id2 as c1, 
              ref_1.student_id2 as c2, 
              ref_3.student_id2 as c3, 
              ref_3.student_id as c4, 
              ref_5.student_id as c5, 
              ref_5.student_id as c6
            from 
              students as ref_5
            where ref_5.student_id2 LIKE
-- 1652743364
 ref_3.student_id)) as subq_1
  where case when (case when EXISTS (
              select  
                  ref_6.student_id as c0, 
                  subq_1.c0 as c1, 
                  subq_1.c0 as c2, 
                  ref_6.student_id2 as c3, 
                  subq_1.c0 as c4, 
                  ref_6.student_id2 as c5, 
                  subq_1.c0 as c6, 
                  63 as c7, 
                  subq_1.c0 as c8, 
                  (select student_id2 from students)
                     as c9, 
                  30 as c10, 
                  ref_6.student_id2 as c11, 
                  ref_6.student_id as c12
                from 
                  students as ref_6
                where ((EXISTS (
                      select  
                          subq_1.c0 as c0, 
                          7 as c1, 
                          ref_6.student_id2 as c2, 
                          ref_7.student_id as c3, 
                          subq_1.c0 as c4, 
                          subq_1.c0 as c5, 
                          subq_1.c0 as c6, 
                          ref_6.student_id2 as c7, 
                          subq_1.c0 as c8, 
                          subq_1.c0 as c9, 
                          ref_6.student_id2 as c10, 
                          ref_7.student_id2 as c11, 
                          ref_7.student_id as c12, 
                          ref_6.student_id2 as c13, 
                          subq_1.c0 as c14, 
                          subq_1.c0 as c15, 
                          ref_6.student_id as c16, 
                          ref_7.student_id2 as c17, 
                          ref_6.student_id2 as c18, 
                          ref_6.student_id2 as c19, 
                          subq_1.c0 as c20, 
                          ref_7.student_id as c21, 
                          subq_1.c0 as c22, 
                          subq_1.c0 as c23, 
                          subq_1.c0 as c24
                        from 
                          students as ref_7
                        where (1<>1))) 
                    or (subq_1.c0 ==
-- 646346768
 ref_6.student_id)) 
                  and (((1=1)) 
                    or (subq_1.c0 >=
-- 1500758826
 subq_1.c0))) then subq_1.c0 else subq_1.c0 end
             MOD
-- 439148632
 TRUNCATE
-- 910045329
(
            cast(cast(null as TEXT) as TEXT),
            cast(subq_1.c0 as DOUBLE))) 
        and (subq_1.c0 is NULL) then subq_1.c0 else subq_1.c0 end
       <=
-- 109987193
 subq_1.c0)
select  
    ref_12.c4 as c0, 
    ref_13.student_id2 as c1, 
    ref_10.c4 as c2, 
    subq_2.c3 as c3, 
    75 as c4
  from 
    students as ref_8
          right join students as ref_9
            right join jennifer_1 as ref_10
            on (((1=1)) 
                or ((1<>1)))
          on (ref_9.student_id >
-- 1536129205
 (select student_id from students)
                )
        left join jennifer_0 as ref_11
              left join jennifer_1 as ref_12
              on (ref_12.c0 is not NULL)
            left join students as ref_13
            on ((ref_11.c3 is not NULL) 
                and ((ref_11.c3 is NULL) 
                  or (ref_13.student_id2 LIKE
-- 1652743364
 ref_11.c0)))
          right join jennifer_0 as ref_14
          on ((ref_13.student_id2 is not NULL) 
              or (ref_13.student_id2 LIKE
-- 496387191
 ref_13.student_id2))
        on (((1<>1)) 
            and (ref_10.c6 is not NULL))
      inner join (select  
            ref_15.c2 as c0, 
            ref_17.student_id2 as c1, 
            (select student_id2 from students)
               as c2, 
            ref_15.c2 as c3, 
            ref_15.c0 as c4, 
            ref_15.c0 as c5, 
            (select student_id from students)
               as c6, 
            ref_17.student_id2 as c7, 
            ref_15.c4 as c8, 
            ref_16.student_id2 as c9, 
            ref_16.student_id2 as c10, 
            ref_15.c2 as c11, 
            ref_15.c1 as c12, 
            ref_17.student_id2 as c13, 
            ref_15.c1 as c14, 
            ref_16.student_id as c15, 
            ref_15.c5 as c16, 
            ref_17.student_id as c17, 
            ref_17.student_id as c18, 
            ref_17.student_id2 as c19, 
            ref_17.student_id2 as c20
          from 
            jennifer_0 as ref_15
              inner join students as ref_16
                inner join students as ref_17
                on (((select student_id from students)
                         <=
-- 109987193
 (select student_id from students)
                        ) 
                    or ((ref_17.student_id !=
-- 650868717
 ref_16.student_id) 
                      and ((select student_id from students)
                           =
-- 1519497247
 ref_16.student_id)))
              on (ref_15.c2 ==
-- 646346768
 cast(null as DOUBLE))
          where (select student_id2 from students)
               LIKE
-- 496387191
 (select student_id2 from students)
              ) as subq_2
      on (ref_13.student_id =
-- 1519497247
 subq_2.c6)
  where ref_9.student_id is NULL
