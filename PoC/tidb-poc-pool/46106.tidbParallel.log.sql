select  
  subq_0.c11 as c0, 
  subq_0.c6 as c1, 
  ADDTIME
-- 312197203
(
    subq_0.c22,
    subq_0.c10) as c2, 
  subq_0.c18 as c3
from 
  (select  
        ref_2.student_id as c0, 
        ref_2.student_id as c1, 
        ref_1.xxxxxxxx as c2, 
        ref_0.ttt as c3, 
        ref_1.student_id4 as c4, 
        ref_1.xxxxxxxx as c5, 
        VALUES
-- 1499833713
(
          ref_0.ttt) as c6, 
        ref_2.student_id3 as c7, 
        ref_2.student_id3 as c8, 
        (select student_id from students)
           as c9, 
        ref_2.student_id as c10, 
        ref_1.xxxxxxxx as c11, 
        ref_0.ttt as c12, 
        ref_0.student_id4 as c13, 
        ref_0.xxxxxxxx as c14, 
        ref_1.student_id4 as c15, 
        ref_1.ttt as c16, 
        ref_2.student_id as c17, 
        ref_1.student_id4 as c18, 
        case when ref_1.xxxxxxxx is NULL then ref_1.ttt else ref_1.ttt end
           as c19, 
        ref_0.ttt as c20, 
        nullif(ref_0.xxxxxxxx,
          ref_1.xxxxxxxx) as c21, 
        ref_1.student_id4 as c22, 
        case when ((1=1)) 
            or (EXISTS (
              select  
                  ref_1.ttt as c0
                from 
                  students as ref_3
                where ref_2.student_id2 =
-- 2126558185
 ref_1.ttt)) then ref_2.student_id else ref_2.student_id end
           as c23, 
        ref_2.student_id3 as c24, 
        ref_2.student_id as c25, 
        ref_0.xxxxxxxx as c26, 
        ref_1.student_id4 as c27, 
        ref_0.xxxxxxxx as c28
      from 
        students3 as ref_0
          left join students3 as ref_1
            left join students as ref_2
            on (ref_1.ttt *
-- 535855657
 ref_1.xxxxxxxx)
          on (ref_0.ttt = ref_1.ttt )
      where (1=1)) as subq_0
where (subq_0.c28 <>
-- 727393098
 subq_0.c6) 
  or (subq_0.c24 <>
-- 146988668
 coalesce(subq_0.c19,
      subq_0.c19))