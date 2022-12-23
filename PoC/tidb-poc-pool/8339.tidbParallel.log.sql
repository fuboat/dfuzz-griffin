select  
  subq_0.c10 as c0, 
  subq_0.c3 as c1
from 
  (select  
        ref_5.student_id2 as c0, 
        ref_4.student_id3 as c1, 
        ref_2.student_id3 as c2, 
        ref_5.student_id2 as c3, 
        ref_3.student_id4 as c4, 
        ref_0.student_id2 as c5, 
        ref_6.student_id4 as c6, 
        ref_2.student_id2 as c7, 
        ref_3.ttt as c8, 
        ref_3.xxxxxxxx as c9, 
        (select student_id4 from students3)
           as c10, 
        ref_5.student_id3 as c11, 
        ref_2.student_id as c12, 
        ref_6.student_id4 as c13
      from 
        students as ref_0
              right join students3 as ref_1
              on (ref_1.xxxxxxxx is NULL)
            right join students as ref_2
              inner join students3 as ref_3
                inner join students as ref_4
                on (38 LIKE
-- 44495950
 ref_3.xxxxxxxx)
              on (ref_2.student_id3 ||
-- 43383731
 ref_3.xxxxxxxx)
            on ((1=1))
          inner join students as ref_5
            inner join students3 as ref_6
            on (ref_5.student_id3 = ref_6.student_id4 )
          on (ref_1.xxxxxxxx =
-- 1059847537
 ref_3.student_id4)
      where (ref_4.student_id &&
-- 1883490248
 ref_3.ttt) 
        or (64 XOR
-- 1089775394
 ref_0.student_id2)) as subq_0
where (subq_0.c8 LIKE
-- 1949704895
 VALUES
-- 713512714
(
      subq_0.c9)) 
  and ((subq_0.c8 |
-- 122384560
 subq_0.c9) 
    and (((subq_0.c12 is NULL) 
        or (subq_0.c8 OR
-- 599509803
 subq_0.c3)) 
      and ((subq_0.c8 ||
-- 1150724923
 subq_0.c8) 
        or (subq_0.c8 MOD
-- 2069701101
 subq_0.c8))))