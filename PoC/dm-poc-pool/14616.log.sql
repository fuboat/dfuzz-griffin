WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c2 as c1
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id2 as c1, 
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0
                from 
                  students as ref_1
                where ref_0.student_id LIKE
-- 1286067523
 ref_0.student_id) then ref_0.student_id else ref_0.student_id end
             as c2
        from 
          students as ref_0
        where EXISTS (
          select  
              ref_2.student_id2 as c0, 
              ref_2.student_id2 as c1, 
              ref_2.student_id as c2, 
              ref_0.student_id as c3, 
              ref_2.student_id as c4, 
              (select student_id2 from students)
                 as c5, 
              ref_2.student_id as c6, 
              ref_0.student_id2 as c7, 
              ref_0.student_id2 as c8
            from 
              students as ref_2
            where (ref_2.student_id >
-- 358264653
 ref_2.student_id) 
              or ((ref_0.student_id <>
-- 1811115790
 ref_2.student_id) 
                and ((ref_0.student_id is NULL) 
                  and (ref_0.student_id >
-- 358264653
 ref_2.student_id))))) as subq_0
  where (subq_0.c2 <>
-- 1811115790
 subq_0.c2) 
    and (((select student_id from students)
           >=
-- 261022407
 subq_0.c2) 
      or ((subq_0.c0 LIKE
-- 804278778
 subq_0.c2) 
        or (((subq_0.c2 >
-- 358264653
 subq_0.c2) 
            and (subq_0.c2 LIKE
-- 1597892237
 subq_0.c0)) 
          or (subq_0.c2 <=
-- 1882853772
 subq_0.c2)))))
select  
    ref_3.student_id as c0, 
    ref_4.student_id2 as c1
  from 
    students as ref_3
        inner join students as ref_4
        on ((((ref_3.student_id >=
-- 261022407
 ref_4.student_id) 
                and (ref_4.student_id <=
-- 1882853772
 ref_4.student_id)) 
              or (ref_3.student_id2 LIKE
-- 1746107952
 ref_3.student_id2)) 
            or ((ref_3.student_id LIKE
-- 1597892237
 ref_4.student_id2) 
              and ((1=1))))
      inner join students as ref_5
      on ((1<>1))
  where EXISTS (
    select  
        ref_6.student_id2 as c0, 
        case when 100 is not NULL then ref_3.student_id else ref_3.student_id end
           as c1, 
        ref_6.student_id as c2, 
        ref_6.student_id as c3, 
        HEX
-- 21607430
(
          cast(ref_3.student_id2 as TEXT)) as c4, 
        ref_5.student_id2 as c5, 
        ref_4.student_id2 as c6, 
        ref_6.student_id as c7, 
        ref_4.student_id as c8, 
        ref_4.student_id2 as c9, 
        ref_5.student_id2 as c10, 
        ref_6.student_id as c11, 
        ref_4.student_id2 as c12, 
        ref_3.student_id as c13
      from 
        students as ref_6
      where EXISTS (
        select  
            ref_5.student_id2 as c0, 
            ref_5.student_id2 as c1, 
            (select student_id from students)
               as c2, 
            ref_4.student_id as c3, 
            ref_6.student_id2 as c4, 
            ref_4.student_id2 as c5, 
            ref_5.student_id as c6, 
            ref_7.c1 as c7
          from 
            jennifer_0 as ref_7
          where ref_7.c0 <>
-- 1811115790
 ref_5.student_id))
