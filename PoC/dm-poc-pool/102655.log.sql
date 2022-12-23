WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    87 as c1
  from 
    (select  
          cast(coalesce(ref_0.student_id2,
            ref_0.student_id2) as TEXT) as c0, 
          ref_0.student_id2 as c1, 
          TRUNCATE
-- 612575201
(
            cast(ref_0.student_id as DOUBLE)) as c2, 
          77 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5, 
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_0.student_id as c1, 
                  ref_0.student_id2 as c2, 
                  ref_1.student_id2 as c3, 
                  ref_0.student_id2 as c4, 
                  ref_0.student_id2 as c5, 
                  ref_1.student_id2 as c6
                from 
                  students as ref_1
                where (ref_0.student_id2 is not NULL) 
                  and (ref_0.student_id LIKE
-- 313819730
 ref_1.student_id2)) then ref_0.student_id else ref_0.student_id end
             as c6
        from 
          students as ref_0
        where ref_0.student_id >
-- 1865427373
 ref_0.student_id) as subq_0
  where (case when subq_0.c6 >
-- 1865427373
 subq_0.c6 then subq_0.c6 else subq_0.c6 end
         >=
-- 2056184710
 subq_0.c6) 
    and (subq_0.c2 is NULL))
select  
    subq_1.c6 as c0, 
    subq_1.c4 as c1, 
    subq_1.c12 as c2, 
    subq_1.c10 as c3, 
    subq_1.c12 as c4
  from 
    (select  
          ref_2.c0 as c0, 
          ref_4.c1 as c1, 
          ref_2.c1 as c2, 
          ref_2.c1 as c3, 
          ref_4.c1 as c4, 
          ref_3.student_id2 as c5, 
          ref_3.student_id2 as c6, 
          ref_2.c0 as c7, 
          ref_2.c1 as c8, 
          ref_4.c1 as c9, 
          ref_3.student_id as c10, 
          ref_4.c0 as c11, 
          ref_3.student_id2 as c12, 
          73 as c13
        from 
          jennifer_0 as ref_2
              left join students as ref_3
              on (ref_2.c0 is NULL)
            inner join jennifer_0 as ref_4
            on ((ref_3.student_id <
-- 1727760536
 ref_3.student_id) 
                and (ref_3.student_id is NULL))
        where ref_3.student_id ==
-- 1600999159
 ref_3.student_id) as subq_1
  where subq_1.c10 >=
-- 2056184710
 subq_1.c10
