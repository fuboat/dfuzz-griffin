WITH 
jennifer_0 AS (select  
    (select student_id3 from students)
       as c0, 
    subq_0.c4 as c1, 
    subq_0.c5 as c2, 
    subq_0.c2 as c3
  from 
    (select  
          60 as c0, 
          26 as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id2 as c4, 
          (select student_id2 from students)
             as c5
        from 
          students as ref_0
        where ((1<>1)) 
          and (ref_0.student_id2 &&
-- 1464860959
 ref_0.student_id3)) as subq_0
  where (1=1))
select  
    ref_2.xxxxxxxx as c0, 
    ref_1.c2 as c1
  from 
    jennifer_0 as ref_1
      left join students3 as ref_2
      on ((ref_2.ttt &&
-- 1659510631
 ref_2.xxxxxxxx) 
          and (ref_2.xxxxxxxx LIKE
-- 1326254146
 null))
  where JSON_LENGTH
-- 65549195
(
      VALUES
-- 1357953447
(
        ref_2.ttt)) <
-- 176476224
 ref_2.ttt
