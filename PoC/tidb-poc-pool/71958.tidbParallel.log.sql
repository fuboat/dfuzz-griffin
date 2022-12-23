select  
  ref_3.student_id2 as c0, 
  subq_0.c0 as c1
from 
  (select  
          ref_2.ttt as c0, 
          ref_1.student_id as c1, 
          ref_1.student_id3 as c2, 
          ref_2.student_id4 as c3, 
          ref_2.xxxxxxxx as c4, 
          ref_1.student_id3 as c5, 
          ref_2.xxxxxxxx as c6, 
          ref_0.xxxxxxxx as c7, 
          ref_2.ttt as c8, 
          ref_2.student_id4 as c9
        from 
          students3 as ref_0
              left join students as ref_1
              on (((ref_0.xxxxxxxx <=
-- 1431419379
 ref_0.ttt) 
                    and (ref_0.xxxxxxxx &
-- 1956297539
 ref_0.student_id4)) 
                  and (((((ref_0.xxxxxxxx |
-- 1319041805
 ref_0.ttt) 
                          or ((ref_0.xxxxxxxx ||
-- 1910300925
 ref_0.xxxxxxxx) 
                            and (ref_0.student_id4 %
-- 149798315
 ref_0.ttt))) 
                        or (ref_0.xxxxxxxx OR
-- 1251300606
 ref_1.student_id2)) 
                      and (((1<>1)) 
                        or (ref_0.ttt <>
-- 2025187190
 ref_0.xxxxxxxx))) 
                    or ((1=1))))
            right join students3 as ref_2
            on (ref_0.student_id4 = ref_2.student_id4 )
        where (null %
-- 572660336
 ref_1.student_id3) 
          and (ref_2.ttt OR
-- 885799631
 null)) as subq_0
    right join students as ref_3
    on (subq_0.c2 >=
-- 653448036
 subq_0.c8)
where subq_0.c1 LIKE
-- 655495367
 VALUES
-- 883401305
(
    ref_3.student_id3)