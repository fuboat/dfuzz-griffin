WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c2 as c1, 
    case when subq_0.c1 !=
-- 769078574
 subq_0.c0 then subq_0.c2 else subq_0.c2 end
       as c2, 
    subq_0.c2 as c3, 
    subq_0.c2 as c4, 
    subq_0.c2 as c5, 
    subq_0.c1 as c6, 
    subq_0.c2 as c7, 
    subq_0.c2 as c8, 
    subq_0.c1 as c9, 
    subq_0.c2 as c10, 
    subq_0.c0 as c11, 
    subq_0.c1 as c12, 
    subq_0.c0 as c13, 
    subq_0.c2 as c14, 
    subq_0.c2 as c15, 
    subq_0.c2 as c16, 
    subq_0.c1 as c17, 
    cast(nullif(subq_0.c0,
      subq_0.c1) as DOUBLE) as c18, 
    subq_0.c1 as c19, 
    subq_0.c2 as c20, 
    subq_0.c0 as c21, 
    subq_0.c0 as c22, 
    subq_0.c1 as c23
  from 
    (select  
          case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_1.student_id as c1
                from 
                  students as ref_1
                where ref_1.student_id2 LIKE
-- 606868606
 ref_1.student_id) then ref_0.student_id else ref_0.student_id end
             as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2
        from 
          students as ref_0
        where ref_0.student_id >=
-- 17817277
 ref_0.student_id) as subq_0
  where EXISTS (
    select  
        ref_2.student_id as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2, 
        ref_2.student_id as c3, 
        (select student_id from students)
           as c4, 
        ref_2.student_id2 as c5, 
        subq_0.c0 as c6, 
        ref_2.student_id as c7, 
        ref_2.student_id2 as c8, 
        subq_0.c1 as c9, 
        subq_0.c0 as c10, 
        case when EXISTS (
            select  
                ref_2.student_id2 as c0
              from 
                students as ref_3
              where ref_2.student_id is NULL) then (select student_id from students)
             else (select student_id from students)
             end
           as c11, 
        ref_2.student_id as c12, 
        subq_0.c1 as c13, 
        subq_0.c0 as c14, 
        subq_0.c2 as c15
      from 
        students as ref_2
      where subq_0.c0 LIKE
-- 1169638149
 ref_2.student_id2)), 

jennifer_1 AS (select  
    ref_5.student_id as c0, 
    ref_4.student_id2 as c1, 
    ref_4.student_id as c2, 
    ref_4.student_id2 as c3, 
    cast(coalesce(case when ref_5.student_id =
-- 208010348
 cast(nullif(ref_5.student_id,
            ref_4.student_id) as DOUBLE) then ref_4.student_id2 else ref_4.student_id2 end
        ,
      ref_5.student_id2) as TEXT) as c4
  from 
    students as ref_4
      left join students as ref_5
      on (ref_4.student_id ==
-- 15694469
 ref_4.student_id)
  where cast(null as TEXT) LIKE
-- 606868606
 ref_4.student_id)
select  
    REGEXP_SUBSTR
-- 2098207139
(
      cast(subq_1.c0 as DOUBLE),
      cast((select student_id2 from students)
         as TEXT)) as c0, 
    subq_1.c4 as c1, 
    subq_1.c4 as c2
  from 
    jennifer_0 as ref_6
      right join (select  
            ref_7.c6 as c0, 
            ref_7.c1 as c1, 
            ref_7.c16 as c2, 
            ref_7.c8 as c3, 
            ref_7.c7 as c4
          from 
            jennifer_0 as ref_7
          where (((ref_7.c13 MOD
-- 723586407
 ref_7.c9) 
                and ((1=1))) 
              and (EXISTS (
                select  
                    ref_7.c4 as c0, 
                    ref_8.student_id2 as c1, 
                    ref_7.c21 as c2, 
                    ref_7.c17 as c3, 
                    42 as c4, 
                    ref_8.student_id2 as c5, 
                    ref_7.c14 as c6, 
                    ref_8.student_id2 as c7, 
                    ref_7.c7 as c8
                  from 
                    students as ref_8
                  where ((select student_id2 from students)
                         LIKE
-- 415257294
 ref_8.student_id2) 
                    and ((1=1))))) 
            and (ref_7.c0 !=
-- 769078574
 ref_7.c9)) as subq_1
      on (ref_6.c1 LIKE
-- 607045196
 subq_1.c0)
  where ref_6.c7 >
-- 817126916
 cast(coalesce(ROUND
-- 1820018113
(
        cast(ref_6.c15 as DOUBLE)),
      (select student_id from students)
        ) as DOUBLE)
