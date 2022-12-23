select  
  subq_0.c0 as c0, 
  subq_0.c2 as c1, 
  subq_0.c6 as c2, 
  subq_0.c1 as c3, 
  subq_0.c5 as c4, 
  subq_0.c1 as c5, 
  coalesce(SIN
-- 1073255162
(
      subq_0.c3),
    subq_0.c1) as c6, 
  case when (subq_0.c3 >
-- 246247255
 subq_0.c1) 
      or (subq_0.c4 is NULL) then subq_0.c1 else subq_0.c1 end
     as c7, 
  subq_0.c1 as c8
from 
  (select  
        ref_6.student_id as c0, 
        ref_2.ttt as c1, 
        ref_1.student_id3 as c2, 
        ref_0.xxxxxxxx as c3, 
        (select student_id2 from students)
           as c4, 
        ref_6.student_id as c5, 
        ref_3.student_id as c6
      from 
        students3 as ref_0
          left join students as ref_1
              left join students3 as ref_2
              on ((1<>1))
            left join students as ref_3
                right join students3 as ref_4
                  left join students3 as ref_5
                  on (ref_4.student_id4 &
-- 491705403
 (select student_id from students)
                        )
                on (ref_4.xxxxxxxx MOD
-- 1369602726
 ref_5.xxxxxxxx)
              left join students as ref_6
              on (ref_3.student_id2 ^
-- 802205057
 14)
            on ((1=1))
          on (ref_0.student_id4 <=
-- 201305624
 ref_2.xxxxxxxx)
      where BIN_TO_UUID
-- 1186994949
(
          ref_2.xxxxxxxx,
          ref_0.xxxxxxxx) XOR
-- 1899058025
 VALUES
-- 336428585
(
          ref_0.ttt)) as subq_0
where subq_0.c4 /
-- 1987231011
 subq_0.c3