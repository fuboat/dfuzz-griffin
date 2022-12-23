select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1, 
  subq_0.c3 as c2, 
  coalesce(subq_0.c2,
    subq_0.c2) as c3, 
  subq_1.c0 as c4
from 
  (select  
          ref_1.student_id4 as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.ttt as c2, 
          ref_0.ttt as c3
        from 
          students3 as ref_0
              right join students3 as ref_1
              on ((ref_0.ttt <>
-- 824272813
 ref_1.student_id4) 
                  or (((ref_1.ttt &&
-- 1194953865
 ref_0.xxxxxxxx) 
                      or (((1=1)) 
                        or ((1=1)))) 
                    and ((ref_1.student_id4 &
-- 1411549676
 ref_1.xxxxxxxx) 
                      or (ref_1.xxxxxxxx is NULL))))
            right join students3 as ref_2
              inner join students3 as ref_3
              on (ref_3.student_id4 %
-- 412776091
 ref_3.student_id4)
            on (EXISTS (
                select  
                    ref_2.xxxxxxxx as c0
                  from 
                    students3 as ref_4
                  where ref_4.xxxxxxxx is not NULL))
        where ref_2.student_id4 ||
-- 1500474762
 VALUES
-- 883401305
(
            ref_2.student_id4)) as subq_0
    right join (select  
          ref_5.student_id2 as c0
        from 
          students as ref_5
        where ADDTIME
-- 595311776
(
            null,
            ref_5.student_id2) MOD
-- 1857756970
 null) as subq_1
    on ((subq_0.c0 >=
-- 1908518808
 subq_0.c2) 
        and ((subq_0.c3 !=
-- 1957747793
 subq_1.c0) 
          or (subq_0.c1 <=
-- 2113903881
 subq_0.c0)))
where GREATEST
-- 1131189562
(
    subq_1.c0,
    subq_0.c1) ^
-- 1372261796
 subq_0.c0