select  
  subq_0.c4 as c0, 
  subq_0.c0 as c1, 
  subq_0.c3 as c2, 
  subq_0.c1 as c3
from 
  (select  
        ref_1.student_id4 as c0, 
        ref_0.student_id2 as c1, 
        ref_6.ttt as c2, 
        ref_3.student_id2 as c3, 
        ref_0.student_id as c4, 
        ref_4.ttt as c5
      from 
        students as ref_0
                inner join students3 as ref_1
                  right join students3 as ref_2
                  on (ref_1.ttt = ref_2.ttt )
                on (ref_0.student_id = ref_1.student_id4 )
              left join students as ref_3
                right join students3 as ref_4
                on (ref_3.student_id = ref_4.student_id4 )
              on (((ref_2.ttt is not NULL) 
                    and (ref_2.ttt %
-- 1131176229
 ref_4.student_id4)) 
                  or (ref_3.student_id2 >=
-- 150517567
 ref_4.xxxxxxxx))
            left join students as ref_5
            on (ref_1.ttt AND
-- 1344247686
 ref_2.ttt)
          inner join students3 as ref_6
          on (ref_0.student_id3 = ref_6.student_id4 )
      where ref_2.student_id4 is not NULL) as subq_0
where subq_0.c4 |
-- 1965421244
 nullif((select xxxxxxxx from students3)
      ,
    VALUES
-- 588965557
(
      subq_0.c3))