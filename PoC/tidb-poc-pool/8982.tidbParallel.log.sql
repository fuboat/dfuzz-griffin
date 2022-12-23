select  
  case when subq_2.c0 XOR
-- 974015827
 (select ttt from students3)
         then subq_1.c1 else subq_1.c1 end
     as c0
from 
  (select  
          subq_0.c13 as c0, 
          subq_0.c10 as c1, 
          subq_0.c0 as c2, 
          subq_0.c8 as c3, 
          subq_0.c11 as c4, 
          subq_0.c4 as c5, 
          subq_0.c11 as c6
        from 
          (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id2 as c1, 
                ref_0.student_id3 as c2, 
                ref_0.student_id as c3, 
                ref_0.student_id3 as c4, 
                (select xxxxxxxx from students3)
                   as c5, 
                ref_0.student_id2 as c6, 
                5 as c7, 
                ref_0.student_id as c8, 
                ref_0.student_id3 as c9, 
                ref_0.student_id2 as c10, 
                ref_0.student_id as c11, 
                ref_0.student_id3 as c12, 
                ref_0.student_id2 as c13, 
                ref_0.student_id2 as c14, 
                ref_0.student_id2 as c15, 
                ref_0.student_id3 as c16, 
                ref_0.student_id3 as c17
              from 
                students as ref_0
              where (select xxxxxxxx from students3)
                   ||
-- 888093974
 null) as subq_0
        where subq_0.c12 >
-- 777902837
 subq_0.c5) as subq_1
    left join (select  
          (select xxxxxxxx from students3)
             as c0
        from 
          students3 as ref_1
        where ref_1.ttt OR
-- 1357277495
 ref_1.student_id4) as subq_2
    on (subq_2.c0 =
-- 1310454176
 subq_1.c2)
where (subq_2.c0 ||
-- 888093974
 subq_2.c0) 
  or ((subq_2.c0 &
-- 327350406
 subq_1.c1) 
    and (coalesce(subq_2.c0,
        subq_2.c0) &
-- 1806510936
 VALUES
-- 122436162
(
        subq_2.c0)))