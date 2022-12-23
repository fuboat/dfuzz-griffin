select  
  subq_0.c5 as c0
from 
  (select  
        ref_2.ttt as c0, 
        ref_2.ttt as c1, 
        ref_1.student_id4 as c2, 
        ref_5.student_id3 as c3, 
        ref_5.student_id3 as c4, 
        ref_1.student_id4 as c5
      from 
        students as ref_0
            right join students3 as ref_1
            on (ref_0.student_id OR
-- 1095966189
 ref_0.student_id)
          inner join students3 as ref_2
              right join students3 as ref_3
              on (EXISTS (
                  select  
                      ref_2.ttt as c0, 
                      ref_4.ttt as c1, 
                      ref_2.xxxxxxxx as c2, 
                      ref_2.student_id4 as c3, 
                      ref_4.ttt as c4, 
                      ref_2.ttt as c5, 
                      ref_2.student_id4 as c6, 
                      ref_3.student_id4 as c7, 
                      ref_2.student_id4 as c8, 
                      ref_2.ttt as c9
                    from 
                      students3 as ref_4
                    where (1=1)))
            right join students as ref_5
            on (((1=1)) 
                or (ref_2.ttt LIKE
-- 1722060049
 ref_3.xxxxxxxx))
          on (ref_0.student_id2 ^
-- 40610537
 ref_3.xxxxxxxx)
      where (ref_5.student_id <>
-- 1704365084
 ref_3.ttt) 
        or ((ref_1.xxxxxxxx MOD
-- 1265204346
 ref_1.ttt) 
          and (ref_1.ttt >
-- 1782280524
 ref_0.student_id2))) as subq_0
where ((null ||
-- 1269400346
 subq_0.c3) 
    or ((select student_id from students)
         =
-- 231602422
 VALUES
-- 472493080
(
        subq_0.c0))) 
  and (subq_0.c1 AND
-- 661761152
 subq_0.c5)