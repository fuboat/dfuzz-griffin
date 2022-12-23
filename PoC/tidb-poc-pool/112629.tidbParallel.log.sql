WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          ref_0.ttt as c0
        from 
          students3 as ref_0
        where ref_0.ttt AND
-- 840764704
 ref_0.student_id4) as subq_0
  where (EXISTS (
      select  
          subq_0.c0 as c0, 
          subq_1.c6 as c1, 
          (select student_id3 from students)
             as c2, 
          15 as c3, 
          (select student_id4 from students3)
             as c4
        from 
          (select  
                ref_1.student_id3 as c0, 
                subq_0.c0 as c1, 
                ref_1.student_id as c2, 
                (select student_id2 from students)
                   as c3, 
                subq_0.c0 as c4, 
                (select xxxxxxxx from students3)
                   as c5, 
                subq_0.c0 as c6, 
                ref_1.student_id3 as c7, 
                subq_0.c0 as c8, 
                ref_1.student_id2 as c9, 
                subq_0.c0 as c10
              from 
                students as ref_1
              where (select xxxxxxxx from students3)
                   <
-- 333883724
 subq_0.c0) as subq_1
        where (1<>1))) 
    or (subq_0.c0 <
-- 145847749
 subq_0.c0))
select  
    ref_3.student_id3 as c0, 
    ref_5.student_id as c1
  from 
    students as ref_2
          right join students as ref_3
          on ((select student_id4 from students3)
                 <>
-- 578884665
 (select ttt from students3)
                )
        inner join (select  
              ref_4.student_id as c0, 
              ref_4.student_id3 as c1, 
              ref_4.student_id2 as c2, 
              (select student_id from students)
                 as c3, 
              ref_4.student_id2 as c4, 
              ref_4.student_id3 as c5
            from 
              students as ref_4
            where ((select ttt from students3)
                   AND
-- 840764704
 ref_4.student_id) 
              and ((1<>1))) as subq_2
        on (null ||
-- 1434471058
 null)
      left join students as ref_5
        inner join students3 as ref_6
        on (ref_6.ttt >
-- 455780329
 ref_5.student_id)
      on (ref_6.xxxxxxxx &&
-- 1373191096
 ref_6.ttt)
  where ref_6.xxxxxxxx =
-- 55339813
 case when (ref_3.student_id2 <>
-- 1398104335
 ref_6.xxxxxxxx) 
        or (ref_3.student_id OR
-- 2069701101
 ref_6.ttt) then VALUES
-- 1401255671
(
        subq_2.c4) else VALUES
-- 1401255671
(
        subq_2.c4) end
      
