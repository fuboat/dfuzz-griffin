WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0
  from 
    (select  
          ref_0.student_id as c0, 
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_0.student_id2 as c1, 
                  ref_0.student_id as c2, 
                  (select student_id from students)
                     as c3, 
                  ref_0.student_id as c4, 
                  ref_0.student_id as c5, 
                  ref_1.student_id2 as c6, 
                  ref_0.student_id as c7, 
                  ref_0.student_id2 as c8, 
                  ref_0.student_id2 as c9, 
                  (select student_id2 from students)
                     as c10, 
                  (select student_id from students)
                     as c11, 
                  ref_0.student_id as c12, 
                  ref_1.student_id as c13, 
                  ref_0.student_id as c14, 
                  ref_0.student_id as c15, 
                  ref_0.student_id as c16, 
                  ref_0.student_id2 as c17, 
                  ref_0.student_id as c18, 
                  ref_0.student_id as c19, 
                  ref_1.student_id2 as c20, 
                  99 as c21, 
                  ref_1.student_id2 as c22, 
                  ref_1.student_id as c23, 
                  ref_0.student_id2 as c24, 
                  ref_0.student_id2 as c25, 
                  ref_0.student_id as c26, 
                  ref_0.student_id as c27, 
                  ref_1.student_id2 as c28, 
                  ref_1.student_id2 as c29, 
                  ref_0.student_id as c30, 
                  ref_1.student_id2 as c31, 
                  ref_0.student_id as c32, 
                  ref_1.student_id2 as c33, 
                  ref_1.student_id2 as c34, 
                  ref_1.student_id as c35, 
                  ref_1.student_id2 as c36, 
                  ref_1.student_id2 as c37, 
                  ref_0.student_id2 as c38, 
                  ref_1.student_id2 as c39, 
                  ref_1.student_id2 as c40, 
                  ref_1.student_id2 as c41, 
                  ref_1.student_id as c42
                from 
                  students as ref_1
                where cast(null as TEXT) LIKE
-- 90421335
 ref_1.student_id) then ref_0.student_id else ref_0.student_id end
             as c1
        from 
          students as ref_0
        where EXISTS (
          select  
              ref_2.student_id2 as c0, 
              ref_0.student_id2 as c1, 
              ref_2.student_id2 as c2, 
              ref_2.student_id as c3, 
              (select student_id2 from students)
                 as c4, 
              ref_2.student_id2 as c5
            from 
              students as ref_2
            where ref_0.student_id LIKE
-- 437613210
 ref_0.student_id2)) as subq_0
  where (subq_0.c1 <=
-- 1022185703
 subq_0.c0) 
    or (subq_0.c1 MOD
-- 1914603038
 subq_0.c1))
select  
    (select student_id from students)
       as c0, 
    (select student_id from students)
       as c1, 
    subq_1.c1 as c2, 
    59 as c3, 
    subq_1.c1 as c4, 
    subq_1.c1 as c5, 
    subq_1.c0 as c6
  from 
    (select  
          ref_3.student_id as c0, 
          ref_3.student_id2 as c1
        from 
          students as ref_3
        where ref_3.student_id >
-- 387485478
 ref_3.student_id) as subq_1
  where EXISTS (
    select  
        cast(nullif(ref_4.c0,
          subq_1.c0) as DOUBLE) as c0, 
        ref_4.c0 as c1, 
        subq_1.c0 as c2, 
        subq_1.c1 as c3, 
        ref_4.c0 as c4, 
        ref_4.c0 as c5, 
        ref_4.c0 as c6, 
        ref_4.c0 as c7, 
        ref_4.c0 as c8, 
        (select student_id from students)
           as c9, 
        subq_1.c0 as c10, 
        subq_1.c0 as c11, 
        subq_1.c0 as c12, 
        subq_1.c1 as c13, 
        ref_4.c0 as c14, 
        ref_4.c0 as c15, 
        59 as c16, 
        ref_4.c0 as c17, 
        subq_1.c0 as c18, 
        subq_1.c0 as c19, 
        ref_4.c0 as c20, 
        ref_4.c0 as c21, 
        ref_4.c0 as c22, 
        subq_1.c1 as c23, 
        subq_1.c1 as c24, 
        subq_1.c1 as c25
      from 
        jennifer_0 as ref_4
      where (1<>1))
