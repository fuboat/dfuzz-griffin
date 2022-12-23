select  
  subq_0.c1 as c0, 
  subq_0.c2 as c1
from 
  (select  
        ref_1.student_id3 as c0, 
        ref_1.student_id as c1, 
        ref_2.ttt as c2
      from 
        students3 as ref_0
              inner join students as ref_1
              on (ref_0.xxxxxxxx <
-- 784642806
 ref_0.xxxxxxxx)
            inner join students3 as ref_2
            on ((ref_2.student_id4 %
-- 1617368246
 ref_0.xxxxxxxx) 
                and (ref_0.xxxxxxxx &
-- 1410784446
 ref_0.xxxxxxxx))
          right join students as ref_3
          on (((select student_id from students)
                   >=
-- 1065569095
 ref_1.student_id2) 
              or ((ref_0.ttt <=
-- 824511443
 ref_0.xxxxxxxx) 
                or ((ref_0.xxxxxxxx <=
-- 2112444871
 ref_3.student_id2) 
                  or (ref_0.ttt is NULL))))
      where VALUES
-- 159868253
(
          ref_1.student_id2) MOD
-- 94994285
 ref_0.ttt) as subq_0
where AES_ENCRYPT
-- 1116949916
(
    subq_0.c1,
    subq_0.c2) is not NULL