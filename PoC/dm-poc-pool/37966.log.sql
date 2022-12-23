WITH 
jennifer_0 AS (select  
    (select student_id from students)
       as c0, 
    98 as c1, 
    subq_1.c0 as c2, 
    subq_0.c0 as c3, 
    subq_1.c2 as c4, 
    ref_0.student_id as c5, 
    subq_0.c0 as c6
  from 
    students as ref_0
      inner join (select  
              ref_1.student_id2 as c0, 
              ref_1.student_id as c1
            from 
              students as ref_1
            where EXISTS (
              select  
                  ref_2.student_id2 as c0, 
                  ref_1.student_id as c1, 
                  ref_2.student_id2 as c2, 
                  ref_1.student_id as c3, 
                  46 as c4, 
                  ref_2.student_id as c5, 
                  ref_1.student_id as c6, 
                  (select student_id from students)
                     as c7, 
                  ref_2.student_id2 as c8, 
                  ref_2.student_id2 as c9, 
                  ref_1.student_id2 as c10
                from 
                  students as ref_2
                where (1<>1))) as subq_0
        inner join (select  
              60 as c0, 
              ref_3.student_id as c1, 
              ref_3.student_id as c2, 
              ref_3.student_id2 as c3, 
              ref_3.student_id as c4
            from 
              students as ref_3
            where (ref_3.student_id >=
-- 547224425
 ref_3.student_id) 
              or (ref_3.student_id MOD
-- 1286325968
 cast(null as DOUBLE))) as subq_1
        on (subq_1.c2 !=
-- 1252278825
 subq_1.c4)
      on (((1<>1)) 
          and (subq_1.c4 MOD
-- 1286325968
 subq_1.c2))
  where subq_0.c1 is not NULL), 

jennifer_1 AS (select  
    subq_3.c3 as c0, 
    subq_3.c4 as c1, 
    subq_3.c0 as c2, 
    CHARACTER_LENGTH
-- 1971964385
(
      cast((select student_id2 from students)
         as TEXT)) as c3, 
    subq_3.c6 as c4
  from 
    (select  
          subq_2.c0 as c0, 
          subq_2.c1 as c1, 
          (select student_id from students)
             as c2, 
          subq_2.c1 as c3, 
          subq_2.c1 as c4, 
          subq_2.c1 as c5, 
          subq_2.c0 as c6
        from 
          (select  
                ref_4.student_id2 as c0, 
                ref_4.student_id as c1
              from 
                students as ref_4
              where 33 is not NULL) as subq_2
        where subq_2.c1 is NULL) as subq_3
  where (subq_3.c1 is NULL) 
    or ((subq_3.c4 LIKE
-- 1930703970
 subq_3.c6) 
      and (subq_3.c6 is NULL))), 

jennifer_2 AS (select  
    subq_4.c0 as c0, 
    88 as c1
  from 
    (select  
          ref_6.student_id2 as c0, 
          case when EXISTS (
              select  
                  ref_5.student_id as c0, 
                  ref_5.student_id2 as c1, 
                  ref_5.student_id2 as c2, 
                  ref_7.student_id as c3, 
                  ref_5.student_id2 as c4, 
                  ref_5.student_id2 as c5, 
                  (select student_id2 from students)
                     as c6, 
                  ref_5.student_id as c7, 
                  ref_6.student_id2 as c8
                from 
                  students as ref_7
                where ((1<>1)) 
                  and (ref_6.student_id LIKE
-- 188330210
 ref_5.student_id)) then ref_5.student_id else ref_5.student_id end
             as c1
        from 
          students as ref_5
            left join students as ref_6
            on (ref_5.student_id <
-- 1018238965
 cast(null as DOUBLE))
        where ref_5.student_id is NULL) as subq_4
  where ((subq_4.c0 is NULL) 
      or (case when subq_4.c0 LIKE
-- 752138887
 subq_4.c1 then subq_4.c1 else subq_4.c1 end
           =
-- 1843513546
 subq_4.c1)) 
    and (((subq_4.c1 is NULL) 
        and (subq_4.c1 LIKE
-- 188330210
 subq_4.c1)) 
      or ((select student_id from students)
           ==
-- 834429743
 subq_4.c1)))
select  
    21 as c0, 
    ref_11.c1 as c1
  from 
    jennifer_1 as ref_8
            inner join students as ref_9
            on (ref_9.student_id !=
-- 1252278825
 (select student_id from students)
                  )
          inner join students as ref_10
          on (ref_10.student_id LIKE
-- 1930703970
 ref_8.c2)
        inner join jennifer_2 as ref_11
        on (ref_8.c0 <=
-- 1019192061
 ref_8.c1)
      inner join (select  
            ref_12.student_id2 as c0, 
            ref_12.student_id2 as c1, 
            ref_12.student_id2 as c2, 
            ref_12.student_id as c3, 
            (select student_id from students)
               as c4, 
            ref_12.student_id as c5, 
            ref_12.student_id2 as c6, 
            ref_12.student_id as c7, 
            ref_12.student_id2 as c8, 
            ref_12.student_id2 as c9, 
            ref_12.student_id as c10, 
            ref_12.student_id2 as c11, 
            ref_12.student_id2 as c12
          from 
            students as ref_12
          where ref_12.student_id2 is NULL) as subq_5
      on ((select student_id2 from students)
             LIKE
-- 752138887
 subq_5.c4)
  where cast(nullif(CHAR_LENGTH
-- 1809018734
(
        cast(subq_5.c6 as TEXT)),
      case when subq_5.c3 LIKE
-- 188330210
 ref_10.student_id then subq_5.c7 else subq_5.c7 end
        ) as DOUBLE) ==
-- 834429743
 ref_9.student_id
