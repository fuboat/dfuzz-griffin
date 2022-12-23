select  
  case when (select xxxxxxxx from students3)
         =
-- 2063481264
 subq_0.c1 then subq_1.c0 else subq_1.c0 end
     as c0, 
  subq_0.c6 as c1, 
  subq_1.c0 as c2, 
  subq_1.c0 as c3, 
  RADIANS
-- 173419293
(
    subq_0.c1) as c4, 
  subq_1.c0 as c5, 
  subq_1.c0 as c6, 
  subq_1.c0 as c7, 
  subq_1.c0 as c8, 
  subq_0.c4 as c9, 
  subq_0.c4 as c10, 
  subq_1.c0 as c11, 
  subq_1.c0 as c12, 
  case when subq_0.c5 <=
-- 898073077
 subq_0.c1 then subq_0.c6 else subq_0.c6 end
     as c13, 
  subq_0.c0 as c14, 
  subq_0.c5 as c15, 
  subq_1.c0 as c16, 
  subq_1.c0 as c17, 
  subq_0.c0 as c18, 
  subq_0.c1 as c19, 
  subq_1.c0 as c20, 
  (select xxxxxxxx from students3)
     as c21, 
  subq_1.c0 as c22, 
  subq_1.c0 as c23
from 
  (select  
          ref_2.student_id4 as c0, 
          ref_1.xxxxxxxx as c1, 
          coalesce(ref_2.student_id4,
            ref_3.student_id3) as c2, 
          ref_3.student_id as c3, 
          ref_2.ttt as c4, 
          coalesce(ref_3.student_id,
            1) as c5, 
          ref_1.ttt as c6
        from 
          students3 as ref_0
            left join students3 as ref_1
              inner join students3 as ref_2
                left join students as ref_3
                on (ref_2.xxxxxxxx &
-- 1815368623
 ref_2.xxxxxxxx)
              on (ref_2.xxxxxxxx >=
-- 490371616
 ref_1.student_id4)
            on (ref_3.student_id3 !=
-- 1038455193
 ref_1.xxxxxxxx)
        where ref_2.xxxxxxxx ||
-- 1090924387
 ref_0.ttt) as subq_0
    right join (select  
          (select ttt from students3)
             as c0
        from 
          students as ref_4
        where (select xxxxxxxx from students3)
             &&
-- 1908636548
 ref_4.student_id) as subq_1
    on (subq_0.c4 = subq_1.c0 )
where subq_0.c3 XOR
-- 998437372
 VALUES
-- 825920764
(
    subq_0.c2)