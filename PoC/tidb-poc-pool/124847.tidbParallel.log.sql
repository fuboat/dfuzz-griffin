select  
  (select ttt from students3)
     as c0, 
  subq_0.c3 as c1
from 
  (select  
        ref_2.student_id3 as c0, 
        ref_2.student_id2 as c1, 
        ref_1.xxxxxxxx as c2, 
        ref_3.student_id3 as c3
      from 
        students as ref_0
            right join students3 as ref_1
            on (ref_0.student_id2 = ref_1.student_id4 )
          left join students as ref_2
            left join students as ref_3
            on (ref_2.student_id = ref_3.student_id )
          on ((ref_3.student_id3 is NULL) 
              or (ref_1.xxxxxxxx ||
-- 693203309
 ref_1.student_id4))
      where (ref_1.ttt AND
-- 932074308
 ref_2.student_id) 
        and (((select student_id from students)
               *
-- 1980263431
 ref_3.student_id3) 
          or ((1=1)))) as subq_0
where IFNULL
-- 280907839
(
    subq_0.c3,
    null) MOD
-- 718191779
 BIN_TO_UUID
-- 601349411
(
    subq_0.c2,
    VALUES
-- 229285268
(
      subq_0.c1))