select  
  subq_0.c14 as c0, 
  case when subq_0.c3 |
-- 1959343768
 subq_0.c9 then subq_0.c3 else subq_0.c3 end
     as c1, 
  subq_0.c24 as c2, 
  subq_0.c10 as c3
from 
  (select  
        5 as c0, 
        ref_2.ttt as c1, 
        ref_3.student_id4 as c2, 
        ref_3.xxxxxxxx as c3, 
        ref_0.student_id3 as c4, 
        case when (null ^
-- 2004187516
 (select ttt from students3)
                ) 
            and ((ref_4.ttt is NULL) 
              or (ref_3.ttt |
-- 262692685
 ref_0.student_id2)) then ref_1.student_id4 else ref_1.student_id4 end
           as c5, 
        ref_4.student_id4 as c6, 
        VALUES
-- 30817357
(
          ref_1.xxxxxxxx) as c7, 
        ref_3.ttt as c8, 
        ref_2.xxxxxxxx as c9, 
        ref_2.student_id4 as c10, 
        8 as c11, 
        ref_0.student_id2 as c12, 
        ref_2.student_id4 as c13, 
        ref_0.student_id3 as c14, 
        ref_2.student_id4 as c15, 
        ref_4.xxxxxxxx as c16, 
        ref_4.ttt as c17, 
        12 as c18, 
        ref_0.student_id3 as c19, 
        ref_3.student_id4 as c20, 
        ref_3.student_id4 as c21, 
        ref_0.student_id as c22, 
        96 as c23, 
        ref_1.student_id4 as c24
      from 
        students as ref_0
            inner join students3 as ref_1
            on ((1<>1))
          left join students3 as ref_2
              right join students3 as ref_3
              on (ref_2.student_id4 |
-- 435889744
 ref_2.ttt)
            right join students3 as ref_4
            on ((ref_3.ttt !=
-- 596516649
 ref_3.xxxxxxxx) 
                or (ref_4.ttt |
-- 1985433483
 ref_4.xxxxxxxx))
          on (ref_0.student_id3 *
-- 1231192379
 ref_2.student_id4)
      where (ref_0.student_id2 ||
-- 1388803074
 ref_3.ttt) 
        and (ref_3.ttt ||
-- 2143124030
 SHA2
-- 73070847
(
            ref_3.ttt,
            ref_0.student_id2))) as subq_0
where subq_0.c16 MOD
-- 358532290
 subq_0.c7