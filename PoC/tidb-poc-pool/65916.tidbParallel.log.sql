select  
  coalesce(subq_1.c8,
    subq_1.c3) as c0
from 
  (select  
          ref_3.student_id2 as c0, 
          ref_2.ttt as c1, 
          ref_1.student_id2 as c2
        from 
          students as ref_0
              inner join students as ref_1
                right join students3 as ref_2
                on (ref_2.student_id4 /
-- 1653567869
 ref_2.ttt)
              on ((select ttt from students3)
                     is not NULL)
            left join students as ref_3
            on ((1<>1))
        where ref_1.student_id is not NULL) as subq_0
    inner join (select  
          ref_5.xxxxxxxx as c0, 
          ref_5.ttt as c1, 
          ref_4.xxxxxxxx as c2, 
          ref_7.student_id as c3, 
          ref_5.student_id4 as c4, 
          29 as c5, 
          ref_4.ttt as c6, 
          ref_4.ttt as c7, 
          bit_length
-- 55954327
(
            ref_4.xxxxxxxx) as c8, 
          ref_7.student_id3 as c9, 
          ref_4.xxxxxxxx as c10, 
          ref_6.student_id3 as c11, 
          11 as c12
        from 
          students3 as ref_4
              left join students3 as ref_5
              on (ref_4.student_id4 is not NULL)
            left join students as ref_6
              inner join students as ref_7
              on (null <>
-- 376544687
 null)
            on (ref_6.student_id2 is not NULL)
        where ref_5.xxxxxxxx is NULL) as subq_1
    on (((subq_1.c5 LIKE
-- 1617305843
 subq_1.c2) 
          and ((subq_1.c0 XOR
-- 1571667694
 subq_1.c5) 
            or (subq_0.c0 is NULL))) 
        or (subq_1.c0 XOR
-- 41733544
 subq_1.c6))
where VALUES
-- 2084261667
(
    subq_1.c0) <
-- 2060563645
 subq_1.c1