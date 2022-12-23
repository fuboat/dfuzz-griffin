WITH 
jennifer_0 AS (select  
    ref_0.student_id4 as c0, 
    (select student_id3 from students)
       as c1
  from 
    students3 as ref_0
  where (ref_0.xxxxxxxx /
-- 1939964443
 ref_0.ttt) 
    and (ref_0.ttt is NULL)), 

jennifer_1 AS (select  
    ref_1.student_id4 as c0, 
    CHARACTER_LENGTH
-- 597010431
(
      ref_1.xxxxxxxx) as c1, 
    ref_1.student_id4 as c2, 
    ref_1.xxxxxxxx as c3, 
    ref_1.xxxxxxxx as c4, 
    ref_1.xxxxxxxx as c5, 
    case when ref_1.xxxxxxxx is not NULL then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
       as c6, 
    ref_1.xxxxxxxx as c7, 
    ref_1.student_id4 as c8, 
    ref_1.ttt as c9, 
    ref_1.ttt as c10
  from 
    students3 as ref_1
  where ref_1.ttt XOR
-- 959372260
 ref_1.student_id4)
select  
    subq_0.c3 as c0, 
    subq_0.c15 as c1, 
    subq_0.c3 as c2, 
    subq_1.c1 as c3, 
    subq_0.c10 as c4, 
    subq_0.c10 as c5, 
    (select student_id2 from students)
       as c6, 
    subq_0.c2 as c7, 
    subq_1.c3 as c8, 
    subq_1.c1 as c9, 
    (select xxxxxxxx from students3)
       as c10, 
    subq_0.c12 as c11, 
    subq_0.c7 as c12, 
    NULLIF
-- 399403847
(
      subq_0.c2,
      case when subq_1.c3 XOR
-- 1001089438
 subq_0.c13 then subq_1.c3 else subq_1.c3 end
        ) as c13, 
    subq_0.c8 as c14, 
    subq_1.c2 as c15
  from 
    (select  
            ref_2.c0 as c0, 
            ref_2.c0 as c1, 
            ref_2.c1 as c2, 
            ref_2.c0 as c3, 
            ref_2.c0 as c4, 
            ref_2.c1 as c5, 
            ref_2.c0 as c6, 
            ref_2.c1 as c7, 
            ref_2.c0 as c8, 
            (select student_id4 from students3)
               as c9, 
            ref_2.c1 as c10, 
            ref_2.c0 as c11, 
            ref_2.c0 as c12, 
            ref_2.c0 as c13, 
            ref_2.c0 as c14, 
            ref_2.c0 as c15
          from 
            jennifer_0 as ref_2
          where (EXISTS (
              select  
                  ref_2.c0 as c0, 
                  ref_2.c0 as c1, 
                  ref_2.c1 as c2, 
                  ref_2.c1 as c3
                from 
                  students3 as ref_3
                where (ref_3.xxxxxxxx =
-- 570073850
 ref_3.xxxxxxxx) 
                  or ((1=1)))) 
            and (ref_2.c1 <=
-- 1470503465
 (select ttt from students3)
                )) as subq_0
      left join (select  
            ref_5.ttt as c0, 
            ref_5.ttt as c1, 
            ref_4.c7 as c2, 
            ref_4.c6 as c3
          from 
            jennifer_1 as ref_4
              right join students3 as ref_5
              on (ref_5.xxxxxxxx is not NULL)
          where (1=1)) as subq_1
      on (subq_0.c6 OR
-- 1788014412
 subq_1.c3)
  where subq_0.c2 MOD
-- 2002495425
 VALUES
-- 1791559189
(
      subq_1.c2)
