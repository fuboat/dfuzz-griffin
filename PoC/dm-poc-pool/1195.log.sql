WITH 
jennifer_0 AS (select  
    subq_0.c6 as c0
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id as c1, 
          case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_0.student_id as c1, 
                  ref_0.student_id as c2, 
                  ref_1.student_id as c3, 
                  ref_1.student_id as c4, 
                  ref_1.student_id as c5, 
                  70 as c6, 
                  ref_1.student_id as c7, 
                  ref_1.student_id as c8, 
                  ref_1.student_id as c9, 
                  ref_0.student_id as c10, 
                  ref_1.student_id as c11, 
                  ref_0.student_id as c12
                from 
                  students as ref_1
                where ref_0.student_id LIKE
-- 1511658082
 ref_1.student_id) then ref_0.student_id else ref_0.student_id end
             as c2, 
          ref_0.student_id as c3, 
          58 as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id as c7, 
          (select student_id from students)
             as c8, 
          ref_0.student_id as c9, 
          ref_0.student_id as c10, 
          (select student_id from students)
             as c11
        from 
          students as ref_0
        where ((ref_0.student_id >=
-- 545343058
 ref_0.student_id) 
            and ((1<>1))) 
          and (ref_0.student_id >
-- 1469543483
 ref_0.student_id)) as subq_0
  where EXISTS (
    select  
        subq_0.c2 as c0, 
        case when subq_0.c11 <
-- 1924264286
 subq_0.c9 then (select student_id from students)
             else (select student_id from students)
             end
           as c1, 
        subq_0.c8 as c2, 
        subq_0.c3 as c3, 
        UPPER
-- 1277970780
(
          cast(subq_0.c10 as DOUBLE)) as c4, 
        subq_0.c3 as c5, 
        subq_0.c0 as c6
      from 
        students as ref_2
      where subq_0.c11 MOD
-- 1949378337
 subq_0.c6)), 

jennifer_1 AS (select  
    (select student_id from students)
       as c0
  from 
    (select  
          (select student_id from students)
             as c0, 
          ref_4.student_id as c1, 
          ref_5.student_id as c2, 
          ref_3.student_id as c3, 
          ref_4.student_id as c4, 
          ref_3.student_id as c5, 
          ref_4.student_id as c6
        from 
          students as ref_3
            inner join students as ref_4
              inner join students as ref_5
              on (ref_5.student_id <>
-- 1628846894
 ref_5.student_id)
            on ((1<>1))
        where EXISTS (
          select  
              ref_5.student_id as c0, 
              ref_5.student_id as c1, 
              ref_3.student_id as c2, 
              ref_6.student_id as c3
            from 
              students as ref_6
            where ref_4.student_id ==
-- 139722835
 ref_6.student_id)) as subq_1
  where subq_1.c6 >
-- 1469543483
 subq_1.c5)
select  
    ref_7.c0 as c0, 
    ref_7.c0 as c1, 
    ref_9.student_id as c2, 
    ref_9.student_id as c3, 
    LTRIM
-- 1638462029
(
      cast(subq_2.c2 as DOUBLE),
      cast(subq_2.c2 as DOUBLE)) as c4, 
    ref_9.student_id as c5, 
    ref_9.student_id as c6, 
    ref_9.student_id as c7
  from 
    jennifer_1 as ref_7
        inner join jennifer_0 as ref_8
          inner join students as ref_9
          on (ref_8.c0 is not NULL)
        on (ref_8.c0 >=
-- 545343058
 ref_8.c0)
      inner join (select  
            ref_10.c0 as c0, 
            ref_10.c0 as c1, 
            ref_10.c0 as c2, 
            ref_10.c0 as c3
          from 
            jennifer_0 as ref_10
          where (EXISTS (
              select  
                  ref_10.c0 as c0, 
                  ref_11.c0 as c1, 
                  ref_11.c0 as c2, 
                  ref_10.c0 as c3
                from 
                  jennifer_1 as ref_11
                where (1=1))) 
            and (ref_10.c0 >
-- 1469543483
 ref_10.c0)) as subq_2
      on (subq_2.c3 MOD
-- 1949378337
 subq_2.c0)
  where ((subq_2.c3 !=
-- 1190503441
 ref_9.student_id) 
      and (subq_2.c2 MOD
-- 1949378337
 subq_2.c0)) 
    and (NULLIF
-- 959171794
(
        cast(ref_7.c0 as DOUBLE),
        cast(subq_2.c3 as DOUBLE)) =
-- 1138259617
 subq_2.c0)
