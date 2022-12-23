select  
  coalesce(subq_0.c1,
    subq_0.c14) as c0, 
  25 as c1, 
  (select student_id3 from students)
     as c2, 
  (select student_id4 from students3)
     as c3, 
  subq_0.c3 as c4, 
  (select xxxxxxxx from students3)
     as c5, 
  subq_0.c1 as c6, 
  subq_0.c3 as c7, 
  case when subq_0.c9 &
-- 334001460
 subq_0.c5 then subq_0.c1 else subq_0.c1 end
     as c8, 
  subq_0.c12 as c9, 
  COALESCE
-- 1547315814
(
    subq_0.c11) as c10, 
  subq_0.c12 as c11, 
  subq_0.c1 as c12, 
  nullif(case when subq_0.c9 is not NULL then subq_0.c2 else subq_0.c2 end
      ,
    subq_0.c10) as c13, 
  subq_0.c10 as c14, 
  subq_0.c2 as c15, 
  subq_0.c2 as c16, 
  subq_0.c10 as c17, 
  subq_0.c14 as c18, 
  subq_0.c14 as c19, 
  subq_0.c2 as c20, 
  case when (1<>1) then subq_0.c3 else subq_0.c3 end
     as c21, 
  subq_0.c0 as c22, 
  subq_0.c3 as c23, 
  subq_0.c3 as c24
from 
  (select  
        29 as c0, 
        ref_0.student_id4 as c1, 
        ref_0.xxxxxxxx as c2, 
        ref_0.ttt as c3, 
        46 as c4, 
        VALUES
-- 1549292991
(
          ref_0.xxxxxxxx) as c5, 
        ref_1.student_id as c6, 
        ref_1.student_id3 as c7, 
        ref_0.xxxxxxxx as c8, 
        ref_1.student_id3 as c9, 
        ref_0.xxxxxxxx as c10, 
        ref_1.student_id3 as c11, 
        ref_0.xxxxxxxx as c12, 
        coalesce(ref_0.ttt,
          ref_0.ttt) as c13, 
        ref_1.student_id3 as c14
      from 
        students3 as ref_0
          left join students as ref_1
          on ((ref_0.xxxxxxxx &&
-- 1568334253
 ref_0.xxxxxxxx) 
              and (ref_0.xxxxxxxx <>
-- 281887950
 ref_0.ttt))
      where ref_0.xxxxxxxx &&
-- 1568334253
 IS_IPV4_COMPAT
-- 1172117713
(
          ref_0.ttt)) as subq_0
where subq_0.c7 <=
-- 145142792
 subq_0.c5