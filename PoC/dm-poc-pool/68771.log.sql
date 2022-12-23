WITH 
jennifer_0 AS (select  
    cast(coalesce(subq_0.c9,
      subq_0.c9) as DOUBLE) as c0
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id2 as c5, 
          case when (EXISTS (
                select  
                    ref_0.student_id as c0, 
                    (select student_id2 from students)
                       as c1, 
                    ref_0.student_id as c2, 
                    ref_0.student_id as c3, 
                    ref_0.student_id2 as c4
                  from 
                    students as ref_1
                  where ref_0.student_id LIKE
-- 1988180139
 ref_0.student_id2)) 
              or (ref_0.student_id2 is NULL) then ref_0.student_id else ref_0.student_id end
             as c6, 
          ref_0.student_id2 as c7, 
          ref_0.student_id2 as c8, 
          (select student_id from students)
             as c9, 
          ref_0.student_id as c10
        from 
          students as ref_0
        where EXISTS (
          select  
              ref_2.student_id as c0, 
              ref_2.student_id as c1, 
              ref_0.student_id as c2, 
              ref_0.student_id as c3, 
              ref_2.student_id as c4, 
              ref_0.student_id as c5, 
              ref_0.student_id2 as c6, 
              ref_0.student_id2 as c7, 
              ref_0.student_id2 as c8, 
              ref_0.student_id as c9, 
              ref_2.student_id as c10
            from 
              students as ref_2
            where (1=1))) as subq_0
  where (subq_0.c10 =
-- 1740060707
 subq_0.c6) 
    or ((subq_0.c6 !=
-- 386775660
 subq_0.c10) 
      and ((EXISTS (
          select  
              subq_0.c2 as c0, 
              subq_0.c3 as c1
            from 
              students as ref_3
            where (1=1))) 
        and (EXISTS (
          select  
              ref_4.student_id as c0, 
              ref_4.student_id as c1, 
              39 as c2, 
              ref_4.student_id2 as c3, 
              subq_0.c6 as c4, 
              subq_0.c7 as c5, 
              ref_4.student_id2 as c6, 
              subq_0.c6 as c7, 
              ref_4.student_id2 as c8
            from 
              students as ref_4
            where (subq_0.c9 <>
-- 1760672511
 ref_4.student_id) 
              and (subq_0.c6 !=
-- 386775660
 subq_0.c6))))))
select  
    subq_1.c1 as c0, 
    subq_1.c1 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c1 as c4, 
    subq_1.c1 as c5, 
    subq_1.c1 as c6, 
    subq_1.c1 as c7, 
    subq_1.c0 as c8, 
    subq_1.c2 as c9, 
    subq_1.c2 as c10, 
    subq_1.c1 as c11, 
    subq_1.c0 as c12, 
    LOG10
-- 14524221
(
      cast(case when (1=1) then subq_1.c1 else subq_1.c1 end
         as DOUBLE)) as c13, 
    subq_1.c0 as c14, 
    subq_1.c2 as c15, 
    subq_1.c0 as c16, 
    subq_1.c2 as c17
  from 
    (select  
          77 as c0, 
          ref_5.c0 as c1, 
          ref_5.c0 as c2
        from 
          jennifer_0 as ref_5
            inner join jennifer_0 as ref_6
            on (ref_6.c0 is not NULL)
        where ref_6.c0 is not NULL) as subq_1
  where ((1<>1)) 
    or (((select student_id2 from students)
           LIKE
-- 847922494
 (select student_id from students)
          ) 
      and (case when (subq_1.c2 <=
-- 943346755
 subq_1.c2) 
            and (subq_1.c2 >=
-- 791449650
 subq_1.c2) then (select student_id2 from students)
             else (select student_id2 from students)
             end
           LIKE
-- 1838065961
 GREATEST
-- 1929353718
(
          cast((select student_id2 from students)
             as TEXT),
          cast((select student_id2 from students)
             as TEXT))))
