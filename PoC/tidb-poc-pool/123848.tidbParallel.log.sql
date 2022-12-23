select  
  ref_2.student_id3 as c0, 
  ref_3.ttt as c1, 
  case when ref_3.xxxxxxxx XOR
-- 1043376243
 (select student_id from students)
         then ref_4.student_id2 else ref_4.student_id2 end
     as c2, 
  ref_8.student_id3 as c3, 
  ref_4.student_id3 as c4, 
  (select xxxxxxxx from students3)
     as c5, 
  ref_2.student_id2 as c6, 
  (select student_id3 from students)
     as c7
from 
  students3 as ref_0
            right join students as ref_1
            on (ref_0.xxxxxxxx /
-- 1673155181
 ref_0.xxxxxxxx)
          inner join students as ref_2
          on (ref_0.ttt ||
-- 1355970409
 ref_0.ttt)
        inner join students3 as ref_3
          right join students as ref_4
          on (ref_3.xxxxxxxx ^
-- 1044574246
 30)
        on (ref_0.ttt <=
-- 1909757532
 ref_4.student_id3)
      right join students as ref_5
        inner join (select  
              (select student_id from students)
                 as c0, 
              ref_6.student_id4 as c1
            from 
              students3 as ref_6
            where (1=1)) as subq_0
        on (EXISTS (
            select  
                subq_0.c1 as c0
              from 
                students3 as ref_7
              where subq_0.c1 is not NULL))
      on (ref_2.student_id3 = ref_5.student_id )
    inner join students as ref_8
    on (coalesce(ref_0.ttt,
          (select ttt from students3)
            ) is not NULL)
where ref_0.ttt /
-- 1490865220
 VALUES
-- 2144658322
(
    ref_0.xxxxxxxx)