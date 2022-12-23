select  
  subq_0.c8 as c0, 
  subq_0.c7 as c1, 
  subq_0.c9 as c2, 
  bit_length
-- 2139843865
(
    nullif(subq_0.c3,
      subq_0.c3)) as c3, 
  subq_0.c6 as c4, 
  subq_0.c10 as c5, 
  OCTET_LENGTH
-- 598297049
(
    subq_0.c10) as c6, 
  ln
-- 183995952
(
    subq_0.c8) as c7, 
  73 as c8, 
  subq_0.c1 as c9
from 
  (select  
        ref_1.student_id3 as c0, 
        1 as c1, 
        38 as c2, 
        ref_0.xxxxxxxx as c3, 
        ref_3.student_id4 as c4, 
        ref_0.student_id4 as c5, 
        ref_0.xxxxxxxx as c6, 
        ref_1.student_id3 as c7, 
        ref_0.ttt as c8, 
        2 as c9, 
        (select student_id2 from students)
           as c10
      from 
        students3 as ref_0
          right join students as ref_1
            inner join students3 as ref_2
              left join students3 as ref_3
              on ((EXISTS (
                    select  
                        (select student_id4 from students3)
                           as c0, 
                        ref_3.student_id4 as c1, 
                        ref_2.student_id4 as c2, 
                        ref_4.xxxxxxxx as c3, 
                        ref_2.student_id4 as c4, 
                        ref_2.ttt as c5, 
                        ref_3.xxxxxxxx as c6, 
                        ref_3.student_id4 as c7, 
                        ref_4.student_id4 as c8
                      from 
                        students3 as ref_4
                      where (1=1))) 
                  or (ref_2.student_id4 LIKE
-- 1465597035
 ref_2.xxxxxxxx))
            on (ref_1.student_id !=
-- 1633066900
 ref_3.xxxxxxxx)
          on (ref_0.ttt <
-- 929131227
 ref_3.xxxxxxxx)
      where VALUES
-- 1893122308
(
          ref_3.xxxxxxxx) *
-- 353095589
 ref_0.xxxxxxxx) as subq_0
where subq_0.c8 &
-- 575617312
 subq_0.c8