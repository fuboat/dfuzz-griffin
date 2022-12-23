select  
  subq_0.c4 as c0, 
  nullif(subq_0.c3,
    subq_0.c3) as c1, 
  subq_0.c4 as c2, 
  subq_0.c1 as c3, 
  subq_0.c3 as c4, 
  DAYNAME
-- 989853218
(
    subq_0.c3) as c5, 
  subq_0.c4 as c6, 
  subq_0.c0 as c7, 
  subq_0.c3 as c8
from 
  (select  
        coalesce(ref_0.student_id3,
          ref_2.student_id4) as c0, 
        ref_2.student_id4 as c1, 
        ref_1.xxxxxxxx as c2, 
        ref_1.xxxxxxxx as c3, 
        ref_0.student_id3 as c4
      from 
        students as ref_0
            left join students3 as ref_1
            on (((ref_1.xxxxxxxx OR
-- 71165681
 ref_1.ttt) 
                  and ((ref_1.xxxxxxxx AND
-- 1171538404
 ref_1.ttt) 
                    or (ref_0.student_id3 <=
-- 1734786373
 ref_0.student_id))) 
                or (((select xxxxxxxx from students3)
                       /
-- 1913849180
 ref_1.ttt) 
                  and (ref_1.xxxxxxxx ||
-- 183775171
 ref_0.student_id2)))
          right join students3 as ref_2
          on (ref_1.xxxxxxxx is not NULL)
      where ref_0.student_id2 <=
-- 493505448
 ref_2.ttt) as subq_0
where subq_0.c0 OR
-- 328470209
 case when (nullif(nullif((select ttt from students3)
              ,
            null),
          null) OR
-- 604109392
 GREATEST
-- 2085397700
(
          subq_0.c0,
          subq_0.c3)) 
      and (((select ttt from students3)
             <>
-- 498988752
 coalesce(subq_0.c3,
            subq_0.c2)) 
        and (subq_0.c1 is not NULL)) then VALUES
-- 1530620113
(
      subq_0.c2) else VALUES
-- 1530620113
(
      subq_0.c2) end
    