select  
  subq_0.c12 as c0, 
  ref_5.student_id2 as c1
from 
  (select  
          ref_1.student_id4 as c0, 
          ref_2.student_id as c1, 
          ref_3.ttt as c2, 
          ref_3.student_id4 as c3, 
          ref_4.student_id4 as c4, 
          ref_4.student_id4 as c5, 
          ref_0.xxxxxxxx as c6, 
          ref_0.ttt as c7, 
          ref_0.ttt as c8, 
          ref_0.xxxxxxxx as c9, 
          ref_1.xxxxxxxx as c10, 
          (select student_id3 from students)
             as c11, 
          ref_0.student_id4 as c12, 
          ref_3.ttt as c13, 
          ref_0.ttt as c14, 
          ref_3.xxxxxxxx as c15, 
          ref_0.ttt as c16, 
          ref_1.student_id4 as c17, 
          ref_1.student_id4 as c18, 
          (select student_id3 from students)
             as c19, 
          (select student_id4 from students3)
             as c20
        from 
          students3 as ref_0
                left join students3 as ref_1
                on (ref_0.xxxxxxxx AND
-- 307294213
 ref_0.student_id4)
              left join students as ref_2
              on (ref_1.student_id4 |
-- 1202304040
 ref_1.ttt)
            left join students3 as ref_3
              left join students3 as ref_4
              on (null <>
-- 766221743
 ref_4.student_id4)
            on (ref_1.student_id4 ||
-- 973130968
 ref_0.xxxxxxxx)
        where (ref_1.ttt <
-- 685549484
 ref_3.ttt) 
          and (null !=
-- 151476660
 ref_3.xxxxxxxx)) as subq_0
    inner join students as ref_5
    on (VALUES
-- 709248977
(
          subq_0.c5) XOR
-- 1173404700
 subq_0.c18)
where subq_0.c8 >=
-- 82423444
 subq_0.c7