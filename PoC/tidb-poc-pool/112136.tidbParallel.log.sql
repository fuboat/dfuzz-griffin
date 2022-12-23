select  
  ref_0.student_id3 as c0, 
  subq_1.c4 as c1, 
  subq_0.c1 as c2
from 
  students as ref_0
      inner join (select  
            ref_1.student_id as c0, 
            ref_1.student_id3 as c1, 
            ref_1.student_id2 as c2
          from 
            students as ref_1
          where null XOR
-- 1116194002
 (select ttt from students3)
              ) as subq_0
      on (ref_0.student_id2 = subq_0.c0 )
    inner join (select  
          ref_2.xxxxxxxx as c0, 
          ref_3.student_id2 as c1, 
          (select ttt from students3)
             as c2, 
          ref_3.student_id2 as c3, 
          (select student_id3 from students)
             as c4, 
          ref_2.xxxxxxxx as c5, 
          ref_2.student_id4 as c6, 
          ref_3.student_id3 as c7, 
          (select student_id from students)
             as c8, 
          ref_2.ttt as c9, 
          ref_2.xxxxxxxx as c10, 
          JSON_ARRAY
-- 1083504275
(
            ref_2.xxxxxxxx,
            ref_2.ttt) as c11, 
          ref_2.student_id4 as c12, 
          ref_2.student_id4 as c13, 
          ref_3.student_id as c14, 
          ref_2.ttt as c15, 
          ref_2.student_id4 as c16, 
          ref_2.ttt as c17, 
          ref_2.ttt as c18
        from 
          students3 as ref_2
            right join students as ref_3
            on (ref_2.xxxxxxxx MOD
-- 1471491926
 ref_2.xxxxxxxx)
        where nullif(ref_2.xxxxxxxx,
            (select xxxxxxxx from students3)
              ) MOD
-- 1545073913
 VALUES
-- 1559653541
(
            ref_2.ttt)) as subq_1
    on (subq_1.c5 XOR
-- 1116194002
 subq_1.c18)
where subq_1.c10 ||
-- 364368059
 subq_1.c0