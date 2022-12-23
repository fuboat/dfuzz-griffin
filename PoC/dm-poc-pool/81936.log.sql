WITH 
jennifer_0 AS (select  
    cast(nullif(subq_0.c0,
      subq_0.c0) as INT) as c0
  from 
    (select  
          20 as c0
        from 
          students as ref_0
        where ref_0.student_id2 LIKE
-- 1963140091
 ref_0.student_id) as subq_0
  where (1<>1)), 

jennifer_1 AS (select  
    subq_1.c3 as c0, 
    subq_1.c5 as c1, 
    subq_1.c2 as c2, 
    subq_1.c4 as c3, 
    subq_1.c3 as c4, 
    subq_1.c2 as c5, 
    subq_1.c0 as c6, 
    subq_1.c1 as c7, 
    subq_1.c3 as c8, 
    subq_1.c5 as c9, 
    subq_1.c2 as c10
  from 
    (select  
          7 as c0, 
          ref_1.student_id as c1, 
          ref_1.student_id2 as c2, 
          ref_1.student_id2 as c3, 
          7 as c4, 
          (select student_id2 from students)
             as c5
        from 
          students as ref_1
        where (1<>1)) as subq_1
  where subq_1.c1 <=
-- 1835913922
 cast(coalesce(subq_1.c1,
      subq_1.c1) as DOUBLE)), 

jennifer_2 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    (select student_id2 from students)
       as c2, 
    subq_2.c0 as c3, 
    REGEXP_INSTR
-- 1002044819
(
      cast(cast(null as DOUBLE) as DOUBLE),
      cast((select student_id from students)
         as DOUBLE)) as c4, 
    subq_2.c0 as c5, 
    51 as c6, 
    subq_2.c0 as c7, 
    subq_2.c0 as c8, 
    cast(coalesce(subq_2.c0,
      subq_2.c0) as TEXT) as c9, 
    subq_2.c0 as c10, 
    cast(coalesce(subq_2.c0,
      REPLACE
-- 581492425
(
        cast(REGEXP_SUBSTR
-- 198034307
(
          cast(subq_2.c0 as TEXT),
          cast(subq_2.c0 as TEXT)) as DOUBLE),
        cast((select student_id from students)
           as DOUBLE))) as TEXT) as c11
  from 
    (select  
          case when EXISTS (
              select  
                  ref_2.student_id as c0, 
                  ref_2.student_id as c1, 
                  ref_2.student_id as c2, 
                  ref_2.student_id as c3, 
                  ref_3.student_id as c4, 
                  ref_2.student_id2 as c5
                from 
                  students as ref_3
                where ref_2.student_id2 LIKE
-- 529508606
 ref_2.student_id2) then ref_2.student_id2 else ref_2.student_id2 end
             as c0
        from 
          students as ref_2
        where ref_2.student_id is not NULL) as subq_2
  where cast(null as DOUBLE) LIKE
-- 1622595011
 cast(coalesce(case when ((subq_2.c0 is not NULL) 
            or ((1<>1))) 
          and (subq_2.c0 is NULL) then cast(nullif(cast(coalesce((select student_id from students)
              ,
            (select student_id from students)
              ) as DOUBLE),
          cast(null as DOUBLE)) as DOUBLE) else cast(nullif(cast(coalesce((select student_id from students)
              ,
            (select student_id from students)
              ) as DOUBLE),
          cast(null as DOUBLE)) as DOUBLE) end
        ,
      (select student_id from students)
        ) as DOUBLE))
select  
    subq_3.c2 as c0, 
    subq_3.c3 as c1, 
    case when cast(null as DOUBLE) <
-- 1781801511
 subq_5.c19 then subq_5.c4 else subq_5.c4 end
       as c2, 
    subq_3.c1 as c3, 
    subq_4.c34 as c4, 
    50 as c5
  from 
    (select  
            ref_4.student_id2 as c0, 
            ref_4.student_id as c1, 
            ref_4.student_id as c2, 
            ref_4.student_id2 as c3
          from 
            students as ref_4
          where (select student_id from students)
               LIKE
-- 1622595011
 ref_4.student_id) as subq_3
      right join (select  
              ref_5.c2 as c0, 
              31 as c1, 
              ref_5.c10 as c2, 
              ref_5.c2 as c3, 
              ref_5.c8 as c4, 
              ref_5.c10 as c5, 
              ref_5.c7 as c6, 
              ref_5.c4 as c7, 
              ref_5.c7 as c8, 
              ref_5.c11 as c9, 
              ref_5.c9 as c10, 
              ref_5.c7 as c11, 
              ref_5.c4 as c12, 
              ref_5.c7 as c13, 
              (select student_id2 from students)
                 as c14, 
              ref_5.c9 as c15, 
              ref_5.c1 as c16, 
              87 as c17, 
              ref_5.c4 as c18, 
              ref_5.c11 as c19, 
              ref_5.c5 as c20, 
              ref_5.c9 as c21, 
              ref_5.c8 as c22, 
              ref_5.c8 as c23, 
              ref_5.c3 as c24, 
              ref_5.c2 as c25, 
              ref_5.c1 as c26, 
              ref_5.c7 as c27, 
              ref_5.c4 as c28, 
              ref_5.c6 as c29, 
              ref_5.c4 as c30, 
              ref_5.c10 as c31, 
              ref_5.c2 as c32, 
              ref_5.c9 as c33, 
              ref_5.c4 as c34, 
              ref_5.c4 as c35
            from 
              jennifer_2 as ref_5
            where (ref_5.c4 !=
-- 317457580
 ref_5.c4) 
              or (ref_5.c4 <=
-- 1835913922
 ref_5.c4)) as subq_4
        inner join (select  
              ref_6.student_id as c0, 
              ref_6.student_id2 as c1, 
              (select student_id from students)
                 as c2, 
              ref_6.student_id as c3, 
              ref_6.student_id2 as c4, 
              ref_6.student_id as c5, 
              ref_6.student_id as c6, 
              ref_6.student_id2 as c7, 
              (select student_id from students)
                 as c8, 
              ref_6.student_id2 as c9, 
              ref_6.student_id2 as c10, 
              ref_6.student_id as c11, 
              ref_6.student_id2 as c12, 
              ref_6.student_id as c13, 
              (select student_id from students)
                 as c14, 
              ref_6.student_id as c15, 
              ref_6.student_id2 as c16, 
              ref_6.student_id as c17, 
              ref_6.student_id as c18, 
              ref_6.student_id as c19, 
              ref_6.student_id2 as c20, 
              ref_6.student_id as c21, 
              ref_6.student_id2 as c22, 
              ref_6.student_id2 as c23, 
              ref_6.student_id2 as c24, 
              ref_6.student_id as c25, 
              ref_6.student_id2 as c26, 
              100 as c27, 
              (select student_id from students)
                 as c28, 
              ref_6.student_id as c29, 
              ref_6.student_id as c30, 
              ref_6.student_id2 as c31
            from 
              students as ref_6
            where ref_6.student_id is NULL) as subq_5
        on (subq_5.c17 is NULL)
      on ((1=1))
  where subq_3.c1 <>
-- 2136363551
 (select student_id from students)
      
