select  
  34 as c0, 
  94 as c1, 
  subq_0.c16 as c2, 
  subq_0.c5 as c3, 
  subq_0.c13 as c4, 
  subq_0.c12 as c5, 
  subq_0.c3 as c6, 
  subq_0.c5 as c7, 
  subq_0.c8 as c8, 
  subq_0.c12 as c9, 
  subq_0.c4 as c10, 
  case when subq_0.c4 *
-- 1408492692
 subq_0.c1 then subq_0.c13 else subq_0.c13 end
     as c11
from 
  (select  
        79 as c0, 
        ref_3.xxxxxxxx as c1, 
        ref_0.ttt as c2, 
        ref_5.student_id as c3, 
        ref_5.student_id3 as c4, 
        ref_5.student_id2 as c5, 
        ref_2.ttt as c6, 
        ref_0.ttt as c7, 
        ref_1.ttt as c8, 
        ref_1.student_id4 as c9, 
        ref_0.xxxxxxxx as c10, 
        ref_1.ttt as c11, 
        ref_7.student_id2 as c12, 
        ref_3.ttt as c13, 
        48 as c14, 
        ref_7.student_id as c15, 
        ref_7.student_id as c16
      from 
        students3 as ref_0
            right join students3 as ref_1
              right join students3 as ref_2
              on (null >
-- 1340051498
 ref_2.ttt)
            on ((ref_0.xxxxxxxx |
-- 1007378125
 ref_1.ttt) 
                or (ref_0.ttt /
-- 1312033081
 ref_1.ttt))
          right join students3 as ref_3
            inner join students as ref_4
              inner join students as ref_5
                inner join students3 as ref_6
                  right join students as ref_7
                  on ((ref_6.ttt XOR
-- 1357195540
 ref_6.xxxxxxxx) 
                      or (((1=1)) 
                        or ((ref_6.ttt >
-- 1340051498
 (select ttt from students3)
                              ) 
                          and (ref_6.xxxxxxxx LIKE
-- 457848347
 ref_6.xxxxxxxx))))
                on ((1<>1))
              on (ref_6.ttt |
-- 484763967
 ref_5.student_id3)
            on (((select student_id2 from students)
                     is not NULL) 
                or (ref_3.student_id4 OR
-- 314760620
 ref_3.ttt))
          on (ref_2.xxxxxxxx <
-- 1491567528
 ref_1.xxxxxxxx)
      where (ref_0.xxxxxxxx =
-- 2058375451
 ref_5.student_id) 
        or (ref_3.ttt XOR
-- 1956246677
 ref_5.student_id3)) as subq_0
where VALUES
-- 191860517
(
    subq_0.c4) *
-- 1166024100
 RADIANS
-- 1285750753
(
    subq_0.c1)