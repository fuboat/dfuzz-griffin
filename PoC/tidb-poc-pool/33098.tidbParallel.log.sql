select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  (select student_id2 from students)
     as c2, 
  (select ttt from students3)
     as c3, 
  nullif(subq_0.c9,
    subq_0.c9) as c4, 
  subq_0.c6 as c5, 
  subq_0.c4 as c6
from 
  (select  
        (select ttt from students3)
           as c0, 
        ref_0.ttt as c1, 
        ref_1.student_id4 as c2, 
        ref_0.ttt as c3, 
        ref_3.xxxxxxxx as c4, 
        ref_0.xxxxxxxx as c5, 
        ref_0.xxxxxxxx as c6, 
        case when ref_2.xxxxxxxx /
-- 1351797369
 ref_3.xxxxxxxx then ref_1.ttt else ref_1.ttt end
           as c7, 
        ref_1.student_id4 as c8, 
        ref_2.xxxxxxxx as c9, 
        ref_1.xxxxxxxx as c10, 
        ref_3.student_id4 as c11, 
        ref_1.ttt as c12, 
        ref_3.student_id4 as c13, 
        ref_0.xxxxxxxx as c14, 
        ref_1.ttt as c15
      from 
        students3 as ref_0
              left join students3 as ref_1
              on (ref_0.ttt *
-- 200747796
 ref_0.xxxxxxxx)
            left join students3 as ref_2
            on (ref_0.student_id4 = ref_2.student_id4 )
          right join students3 as ref_3
          on (null <>
-- 1065103348
 ref_1.ttt)
      where ref_2.ttt LIKE
-- 328298285
 ref_0.xxxxxxxx) as subq_0
where (null XOR
-- 1353436873
 subq_0.c15) 
  or (VALUES
-- 820830304
(
      subq_0.c7) &&
-- 1330573317
 subq_0.c0)