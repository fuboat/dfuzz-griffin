select  
  DAY
-- 306851320
(
    ref_0.xxxxxxxx) as c0
from 
  students3 as ref_0
      right join students as ref_1
      on (ref_0.student_id4 &
-- 1889947178
 50)
    inner join students as ref_2
    on (ref_1.student_id2 = ref_2.student_id )
where (VALUES
-- 1594643385
(
      ref_0.ttt) MOD
-- 70636429
 ref_2.student_id) 
  and ((((EXISTS (
          select  
              ref_2.student_id3 as c0
            from 
              students as ref_3
            where EXISTS (
              select  
                  ref_3.student_id3 as c0, 
                  ref_2.student_id3 as c1, 
                  ref_4.xxxxxxxx as c2, 
                  ref_0.xxxxxxxx as c3, 
                  ref_2.student_id2 as c4, 
                  5 as c5, 
                  ref_2.student_id as c6, 
                  ref_3.student_id as c7, 
                  ref_4.student_id4 as c8, 
                  ref_2.student_id3 as c9, 
                  ref_3.student_id2 as c10, 
                  ref_4.xxxxxxxx as c11, 
                  ref_2.student_id2 as c12
                from 
                  students3 as ref_4
                where ((1=1)) 
                  and (89 |
-- 521035021
 ref_0.student_id4)))) 
        or (ref_2.student_id3 is not NULL)) 
      and ((ref_0.ttt <
-- 165344818
 ref_0.student_id4) 
        or (ref_0.xxxxxxxx &&
-- 791698927
 ref_1.student_id))) 
    and (ref_0.ttt is NULL))