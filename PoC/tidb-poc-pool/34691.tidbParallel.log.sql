select  
  subq_0.c1 as c0, 
  subq_0.c3 as c1
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_1.student_id4 as c1, 
        case when ref_2.ttt <=
-- 310123202
 ref_1.student_id4 then ref_1.student_id4 else ref_1.student_id4 end
           as c2, 
        ref_0.student_id as c3, 
        VALUES
-- 191860517
(
          ref_0.student_id3) as c4, 
        (select student_id4 from students3)
           as c5
      from 
        students as ref_0
            inner join students3 as ref_1
            on ((((ref_1.xxxxxxxx AND
-- 1646400734
 ref_0.student_id2) 
                    or (null >=
-- 1256437032
 ref_1.ttt)) 
                  and ((ref_1.ttt &&
-- 1885699776
 ref_0.student_id3) 
                    and (ref_0.student_id3 =
-- 2110122439
 (select ttt from students3)
                        ))) 
                and ((ref_1.ttt OR
-- 1081038894
 ref_1.ttt) 
                  or (ref_1.xxxxxxxx <=
-- 1278547491
 62)))
          right join students3 as ref_2
          on ((select student_id from students)
                 >
-- 1597229291
 ref_2.student_id4)
      where (1=1)) as subq_0
where ((BIT_COUNT
-- 546280603
(
        subq_0.c1) &
-- 1284218236
 (select ttt from students3)
        ) 
    or ((select ttt from students3)
         OR
-- 532041598
 subq_0.c4)) 
  and ((subq_0.c4 /
-- 685549484
 (select ttt from students3)
        ) 
    and ((1=1)))