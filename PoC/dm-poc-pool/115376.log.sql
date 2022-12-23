WITH 
jennifer_0 AS (select  
    (select student_id from students)
       as c0
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id2 as c3, 
          (select student_id from students)
             as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id as c7, 
          ref_0.student_id as c8, 
          ref_0.student_id2 as c9, 
          ref_0.student_id as c10, 
          case when EXISTS (
              select  
                  ref_0.student_id2 as c0, 
                  ref_0.student_id2 as c1, 
                  ref_1.student_id2 as c2, 
                  ref_1.student_id2 as c3, 
                  ref_1.student_id as c4, 
                  ref_0.student_id2 as c5, 
                  ref_1.student_id as c6, 
                  ref_1.student_id2 as c7, 
                  ref_1.student_id as c8, 
                  ref_0.student_id as c9, 
                  ref_1.student_id as c10, 
                  ref_0.student_id2 as c11
                from 
                  students as ref_1
                where (ref_1.student_id LIKE
-- 890060908
 ref_0.student_id2) 
                  or (EXISTS (
                    select  
                        ref_1.student_id2 as c0, 
                        ref_2.student_id as c1, 
                        ref_1.student_id as c2
                      from 
                        students as ref_2
                      where ref_0.student_id LIKE
-- 890060908
 ref_0.student_id2))) then ref_0.student_id else ref_0.student_id end
             as c11, 
          ref_0.student_id as c12, 
          ref_0.student_id as c13, 
          ref_0.student_id as c14, 
          ref_0.student_id2 as c15, 
          ref_0.student_id as c16, 
          (select student_id from students)
             as c17, 
          case when ref_0.student_id MOD
-- 355126162
 ref_0.student_id then ref_0.student_id else ref_0.student_id end
             as c18, 
          ref_0.student_id as c19, 
          ref_0.student_id as c20, 
          ref_0.student_id2 as c21
        from 
          students as ref_0
        where (ref_0.student_id2 is NULL) 
          and ((select student_id from students)
               <=
-- 2045064825
 ref_0.student_id)) as subq_0
  where (case when subq_0.c18 LIKE
-- 1375552878
 subq_0.c13 then cast(coalesce(subq_0.c11,
          subq_0.c2) as DOUBLE) else cast(coalesce(subq_0.c11,
          subq_0.c2) as DOUBLE) end
         MOD
-- 355126162
 subq_0.c10) 
    or (subq_0.c19 !=
-- 693866392
 subq_0.c2))
select  
    ref_3.student_id as c0, 
    ref_4.student_id as c1, 
    ref_4.student_id2 as c2, 
    (select student_id2 from students)
       as c3, 
    ref_3.student_id as c4, 
    ref_4.student_id as c5, 
    ref_3.student_id as c6, 
    SOUNDEX
-- 865845082
(
      cast(ref_4.student_id as DOUBLE)) as c7, 
    ref_3.student_id as c8, 
    ref_4.student_id2 as c9, 
    ref_4.student_id as c10, 
    ref_4.student_id2 as c11, 
    ref_5.student_id as c12, 
    ref_3.student_id as c13, 
    ref_4.student_id as c14, 
    35 as c15, 
    ref_3.student_id as c16, 
    case when ((EXISTS (
            select  
                ref_4.student_id2 as c0, 
                ref_6.student_id as c1, 
                (select student_id2 from students)
                   as c2, 
                ref_6.student_id2 as c3, 
                ref_4.student_id as c4, 
                ref_5.student_id as c5, 
                ref_3.student_id2 as c6, 
                ref_6.student_id2 as c7, 
                ref_4.student_id2 as c8
              from 
                students as ref_6
              where ref_5.student_id2 is not NULL)) 
          and (EXISTS (
            select  
                ref_5.student_id as c0, 
                ref_7.student_id2 as c1, 
                ref_4.student_id as c2, 
                ref_7.student_id2 as c3, 
                (select student_id from students)
                   as c4, 
                ref_5.student_id2 as c5, 
                ref_7.student_id2 as c6, 
                ref_5.student_id as c7, 
                ref_5.student_id2 as c8, 
                ref_3.student_id2 as c9, 
                ref_4.student_id2 as c10, 
                ref_7.student_id as c11, 
                61 as c12, 
                ref_5.student_id2 as c13, 
                ref_5.student_id as c14
              from 
                students as ref_7
              where ref_7.student_id >
-- 228698447
 ref_3.student_id))) 
        or (ref_3.student_id >
-- 228698447
 ref_4.student_id) then ref_3.student_id else ref_3.student_id end
       as c17, 
    ref_4.student_id as c18, 
    ref_5.student_id as c19, 
    ref_5.student_id2 as c20, 
    76 as c21, 
    ref_3.student_id2 as c22, 
    ref_3.student_id as c23
  from 
    students as ref_3
        right join students as ref_4
        on (ref_4.student_id <=
-- 2045064825
 ref_3.student_id)
      right join students as ref_5
      on (ref_4.student_id LIKE
-- 1375552878
 cast(nullif(ref_3.student_id,
            ref_3.student_id) as DOUBLE))
  where EXISTS (
    select  
        ref_8.c0 as c0
      from 
        jennifer_0 as ref_8
      where ref_8.c0 <>
-- 159897004
 cast(null as DOUBLE))
