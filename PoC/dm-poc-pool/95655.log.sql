WITH 
jennifer_0 AS (select  
    subq_0.c7 as c0, 
    UCASE
-- 1208734689
(
      cast(subq_0.c0 as TEXT)) as c1, 
    subq_0.c7 as c2, 
    subq_0.c8 as c3, 
    subq_0.c7 as c4, 
    subq_0.c1 as c5, 
    subq_0.c0 as c6, 
    subq_0.c4 as c7, 
    subq_0.c9 as c8, 
    subq_0.c1 as c9
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id2 as c3, 
          case when (EXISTS (
                select  
                    ref_1.student_id2 as c0, 
                    ref_0.student_id2 as c1, 
                    ref_1.student_id as c2
                  from 
                    students as ref_1
                  where EXISTS (
                    select  
                        ref_0.student_id2 as c0, 
                        ref_0.student_id2 as c1, 
                        ref_0.student_id2 as c2, 
                        ref_2.student_id as c3, 
                        ref_1.student_id as c4, 
                        ref_1.student_id2 as c5, 
                        ref_1.student_id as c6, 
                        ref_0.student_id2 as c7, 
                        ref_0.student_id2 as c8, 
                        ref_2.student_id as c9, 
                        ref_1.student_id2 as c10, 
                        ref_0.student_id2 as c11, 
                        ref_1.student_id2 as c12
                      from 
                        students as ref_2
                      where ref_1.student_id2 LIKE
-- 650376838
 ref_0.student_id))) 
              or (((1<>1)) 
                and (ref_0.student_id !=
-- 829056151
 ref_0.student_id)) then ref_0.student_id else ref_0.student_id end
             as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id as c7, 
          ref_0.student_id2 as c8, 
          ref_0.student_id as c9
        from 
          students as ref_0
        where ref_0.student_id >
-- 977987422
 (select student_id from students)
            ) as subq_0
  where (subq_0.c6 <=
-- 376291125
 subq_0.c4) 
    and ((subq_0.c4 <>
-- 2052854602
 subq_0.c2) 
      or (subq_0.c6 <
-- 2008572202
 (select student_id from students)
          )))
select  
    subq_2.c5 as c0, 
    ref_3.student_id as c1, 
    ref_3.student_id as c2, 
    subq_2.c2 as c3, 
    subq_1.c1 as c4, 
    subq_2.c1 as c5, 
    ref_3.student_id2 as c6, 
    subq_2.c4 as c7, 
    subq_2.c3 as c8, 
    subq_1.c0 as c9
  from 
    students as ref_3
        right join (select  
              65 as c0, 
              ref_4.student_id2 as c1, 
              (select student_id from students)
                 as c2, 
              73 as c3, 
              (select student_id2 from students)
                 as c4, 
              ref_4.student_id2 as c5, 
              ref_4.student_id2 as c6
            from 
              students as ref_4
            where ref_4.student_id2 LIKE
-- 1767261420
 ref_4.student_id2) as subq_1
        on (subq_1.c1 LIKE
-- 1767261420
 subq_1.c5)
      inner join (select  
            (select student_id from students)
               as c0, 
            ref_5.c1 as c1, 
            ref_5.c2 as c2, 
            ref_5.c5 as c3, 
            ref_5.c2 as c4, 
            ref_5.c2 as c5
          from 
            jennifer_0 as ref_5
          where (1=1)) as subq_2
      on (subq_2.c5 <>
-- 2052854602
 ref_3.student_id)
  where subq_1.c0 is NULL
