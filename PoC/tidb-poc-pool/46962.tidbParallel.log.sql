select  
  subq_0.c3 as c0, 
  subq_0.c5 as c1, 
  subq_0.c6 as c2, 
  subq_0.c9 as c3
from 
  (select  
        ref_1.xxxxxxxx as c0, 
        ref_0.student_id2 as c1, 
        ref_3.student_id as c2, 
        ref_2.xxxxxxxx as c3, 
        ref_3.student_id3 as c4, 
        11 as c5, 
        ref_0.student_id as c6, 
        ref_2.xxxxxxxx as c7, 
        ref_1.xxxxxxxx as c8, 
        ref_4.student_id as c9, 
        ref_0.student_id as c10
      from 
        students as ref_0
          left join students3 as ref_1
              inner join students3 as ref_2
                right join students as ref_3
                on (ref_2.xxxxxxxx !=
-- 346034021
 (select xxxxxxxx from students3)
                      )
              on ((ref_2.student_id4 /
-- 690403859
 ref_2.xxxxxxxx) 
                  or (ref_1.xxxxxxxx AND
-- 1068618951
 ref_1.ttt))
            inner join students as ref_4
            on (ref_2.student_id4 &
-- 934215677
 ref_1.ttt)
          on (ref_2.student_id4 ||
-- 1924092345
 ref_1.xxxxxxxx)
      where acos
-- 444917079
(
          ref_1.xxxxxxxx) is NULL) as subq_0
where subq_0.c8 <
-- 932722709
 case when (1=1) then VALUES
-- 1555368808
(
      subq_0.c7) else VALUES
-- 1555368808
(
      subq_0.c7) end
    