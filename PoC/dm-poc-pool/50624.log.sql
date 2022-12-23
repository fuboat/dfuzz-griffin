WITH 
jennifer_0 AS (select  
    ref_2.student_id2 as c0, 
    subq_0.c0 as c1, 
    ref_3.student_id as c2, 
    ref_0.student_id as c3, 
    GREATEST
-- 599203049
(
      cast(ref_3.student_id2 as TEXT),
      cast((select student_id from students)
         as DOUBLE)) as c4, 
    (select student_id from students)
       as c5, 
    ref_3.student_id2 as c6, 
    ref_0.student_id2 as c7, 
    ref_2.student_id as c8, 
    ref_3.student_id as c9, 
    subq_0.c0 as c10
  from 
    students as ref_0
        inner join (select  
                ref_1.student_id as c0
              from 
                students as ref_1
              where ref_1.student_id LIKE
-- 1870464947
 ref_1.student_id2) as subq_0
          left join students as ref_2
          on (((1=1)) 
              and ((((1<>1)) 
                  or ((1<>1))) 
                and (ref_2.student_id LIKE
-- 1870464947
 ref_2.student_id2)))
        on (subq_0.c0 is not NULL)
      inner join students as ref_3
      on ((ref_2.student_id2 LIKE
-- 496387191
 ref_0.student_id2) 
          and (subq_0.c0 is NULL))
  where ref_2.student_id !=
-- 650868717
 ref_0.student_id), 

jennifer_1 AS (select  
    89 as c0, 
    subq_1.c15 as c1
  from 
    (select  
          ref_4.student_id as c0, 
          94 as c1, 
          ref_4.student_id as c2, 
          ref_4.student_id as c3, 
          ref_4.student_id as c4, 
          ref_4.student_id2 as c5, 
          ref_4.student_id2 as c6, 
          ref_4.student_id2 as c7, 
          case when EXISTS (
              select  
                  ref_5.student_id as c0, 
                  ref_4.student_id as c1, 
                  ref_4.student_id as c2, 
                  ref_5.student_id as c3, 
                  ref_4.student_id2 as c4
                from 
                  students as ref_5
                where (ref_5.student_id LIKE
-- 1870464947
 ref_5.student_id2) 
                  and (((22 is NULL) 
                      and (ref_4.student_id2 is not NULL)) 
                    and (ref_4.student_id2 LIKE
-- 496387191
 ref_5.student_id2))) then (select student_id2 from students)
               else (select student_id2 from students)
               end
             as c8, 
          ref_4.student_id as c9, 
          ref_4.student_id2 as c10, 
          ref_4.student_id as c11, 
          ref_4.student_id as c12, 
          GREATEST
-- 343352742
(
            cast(ref_4.student_id as DOUBLE),
            cast(ref_4.student_id as DOUBLE)) as c13, 
          ref_4.student_id as c14, 
          ref_4.student_id as c15, 
          ref_4.student_id2 as c16, 
          ref_4.student_id as c17
        from 
          students as ref_4
        where (ref_4.student_id >
-- 1536129205
 ref_4.student_id) 
          or (ref_4.student_id MOD
-- 439148632
 ref_4.student_id)) as subq_1
  where (EXISTS (
      select  
          subq_1.c8 as c0
        from 
          students as ref_6
        where (1=1))) 
    or (((1=1)) 
      and ((subq_1.c4 =
-- 1519497247
 subq_1.c4) 
        and ((1<>1)))))
select  
    ref_9.c6 as c0, 
    cast(coalesce(subq_2.c1,
      subq_3.c6) as DOUBLE) as c1, 
    ref_9.c4 as c2
  from 
    jennifer_1 as ref_7
          left join students as ref_8
            inner join jennifer_0 as ref_9
            on (ref_9.c1 >=
-- 1500758826
 ref_9.c9)
          on (ref_9.c1 >=
-- 1500758826
 ref_9.c2)
        right join jennifer_0 as ref_10
        on (ref_9.c0 LIKE
-- 496387191
 ref_10.c4)
      inner join jennifer_1 as ref_11
          left join (select  
                ref_12.student_id as c0, 
                ref_12.student_id as c1, 
                ref_12.student_id as c2, 
                ref_12.student_id2 as c3, 
                ref_12.student_id2 as c4
              from 
                students as ref_12
              where (1<>1)) as subq_2
          on (subq_2.c0 LIKE
-- 890117155
 ref_11.c1)
        inner join (select  
              ref_14.student_id as c0, 
              ref_14.student_id as c1, 
              ref_13.student_id2 as c2, 
              ref_14.student_id2 as c3, 
              ref_14.student_id as c4, 
              ref_14.student_id2 as c5, 
              ref_13.student_id as c6, 
              ref_14.student_id2 as c7
            from 
              students as ref_13
                left join students as ref_14
                on ((1=1))
            where ref_14.student_id2 is not NULL) as subq_3
        on (subq_3.c0 >
-- 1536129205
 (select student_id from students)
              )
      on (ref_10.c9 = subq_2.c0 )
  where ref_8.student_id2 is not NULL
