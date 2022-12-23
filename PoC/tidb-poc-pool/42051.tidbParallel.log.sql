WITH 
jennifer_0 AS (select  
    ref_0.xxxxxxxx as c0, 
    ref_0.xxxxxxxx as c1, 
    ref_0.student_id4 as c2, 
    ref_0.ttt as c3, 
    ref_0.xxxxxxxx as c4, 
    ref_0.ttt as c5, 
    ref_0.xxxxxxxx as c6, 
    ref_0.ttt as c7
  from 
    students3 as ref_0
  where ((ref_0.ttt ^
-- 790104068
 ref_0.ttt) 
      or (ref_0.student_id4 *
-- 368163787
 ref_0.ttt)) 
    or (case when ref_0.ttt is NULL then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
         OR
-- 1004012459
 (select ttt from students3)
        ))
select  
    subq_0.c5 as c0
  from 
    (select  
          ref_2.c6 as c0, 
          ref_2.c6 as c1, 
          25 as c2, 
          ref_3.c0 as c3, 
          ref_3.c5 as c4, 
          ref_1.student_id2 as c5, 
          ref_1.student_id3 as c6
        from 
          students as ref_1
              left join jennifer_0 as ref_2
              on (ref_2.c5 %
-- 1894568290
 ref_2.c5)
            left join jennifer_0 as ref_3
            on (ref_1.student_id is NULL)
        where ref_1.student_id3 /
-- 2132885249
 ref_3.c2) as subq_0
  where subq_0.c4 XOR
-- 1571667694
 VALUES
-- 932167852
(
      subq_0.c3)
