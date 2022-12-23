select  
  subq_0.c1 as c0
from 
  (select  
        VALUES
-- 691531229
(
          ref_2.ttt) as c0, 
        ref_4.student_id as c1
      from 
        students as ref_0
            inner join students3 as ref_1
              left join students3 as ref_2
              on (ref_1.ttt |
-- 574027320
 ref_1.xxxxxxxx)
            on (ref_1.xxxxxxxx ^
-- 1098809452
 ref_1.student_id4)
          right join students3 as ref_3
              left join students as ref_4
              on (ref_3.student_id4 is NULL)
            left join students3 as ref_5
            on (((ref_3.ttt LIKE
-- 1031625998
 ref_5.xxxxxxxx) 
                  and (ref_5.xxxxxxxx <
-- 501797827
 ref_5.ttt)) 
                or (ref_4.student_id2 &
-- 875717581
 70))
          on ((ref_3.ttt =
-- 865640296
 (select xxxxxxxx from students3)
                  ) 
              and (((ref_4.student_id3 <
-- 642527007
 ref_1.xxxxxxxx) 
                  and ((1=1))) 
                or ((ref_1.student_id4 >
-- 389474193
 ref_2.xxxxxxxx) 
                  and ((ref_5.xxxxxxxx is NULL) 
                    or (ref_1.ttt &
-- 613418791
 ref_1.student_id4)))))
      where ref_2.xxxxxxxx <
-- 310123202
 ref_0.student_id3) as subq_0
where ((((select student_id4 from students3)
           <>
-- 1944644439
 null) 
      or (subq_0.c0 &
-- 613418791
 subq_0.c1)) 
    and ((subq_0.c0 |
-- 867266229
 (select student_id4 from students3)
          ) 
      or (subq_0.c1 AND
-- 661625290
 subq_0.c0))) 
  and (subq_0.c0 XOR
-- 78432299
 subq_0.c1)