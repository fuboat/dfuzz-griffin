select  
  ref_3.ttt as c0
from 
  students3 as ref_0
        inner join students as ref_1
        on (ref_1.student_id is not NULL)
      right join (select  
              ref_2.student_id2 as c0, 
              ref_2.student_id3 as c1
            from 
              students as ref_2
            where ref_2.student_id2 |
-- 751598256
 null) as subq_0
        right join students3 as ref_3
        on (ref_3.student_id4 AND
-- 1388748132
 ref_3.ttt)
      on (ref_0.xxxxxxxx !=
-- 305263243
 ref_0.ttt)
    inner join (select  
          ref_4.ttt as c0
        from 
          students3 as ref_4
        where EXISTS (
          select  
              ref_4.student_id4 as c0, 
              ref_4.student_id4 as c1, 
              ref_5.student_id2 as c2, 
              ref_4.xxxxxxxx as c3
            from 
              students as ref_5
            where ref_4.xxxxxxxx is NULL)) as subq_1
    on (ref_3.xxxxxxxx is not NULL)
where (((1<>1)) 
    or (ref_0.student_id4 =
-- 453222190
 ref_1.student_id3)) 
  and ((ref_3.xxxxxxxx ^
-- 1289592972
 VALUES
-- 134406340
(
        ref_3.xxxxxxxx)) 
    or ((ref_3.student_id4 XOR
-- 22438616
 subq_1.c0) 
      and ((ref_3.ttt =
-- 1911257971
 ref_3.xxxxxxxx) 
        or ((1=1)))))