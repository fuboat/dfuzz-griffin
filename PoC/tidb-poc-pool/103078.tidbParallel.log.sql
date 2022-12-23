select  
  subq_0.c0 as c0, 
  subq_0.c2 as c1, 
  44 as c2, 
  subq_0.c1 as c3, 
  subq_0.c2 as c4, 
  subq_0.c1 as c5, 
  subq_0.c2 as c6
from 
  (select  
        ref_1.student_id2 as c0, 
        ref_3.student_id3 as c1, 
        ref_0.xxxxxxxx as c2
      from 
        students3 as ref_0
          right join students as ref_1
              inner join students3 as ref_2
              on (ref_2.xxxxxxxx >
-- 1915554257
 ref_2.student_id4)
            inner join students as ref_3
              inner join students3 as ref_4
              on (ref_3.student_id2 = ref_4.student_id4 )
            on (ref_4.ttt is NULL)
          on (ref_3.student_id >=
-- 335322394
 ref_2.ttt)
      where (ref_4.xxxxxxxx *
-- 1490865220
 ref_2.xxxxxxxx) 
        or ((select student_id2 from students)
             is not NULL)) as subq_0
where ((null AND
-- 661625290
 subq_0.c0) 
    and ((select ttt from students3)
         XOR
-- 657994585
 subq_0.c2)) 
  or (subq_0.c2 <
-- 207805037
 VALUES
-- 1184726823
(
      subq_0.c2))