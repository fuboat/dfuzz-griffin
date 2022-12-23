select  
  (select student_id3 from students)
     as c0
from 
  (select  
        ref_7.xxxxxxxx as c0, 
        ref_7.xxxxxxxx as c1, 
        ref_2.student_id3 as c2, 
        ref_0.student_id as c3, 
        ref_5.student_id3 as c4, 
        ref_2.student_id3 as c5, 
        ref_6.student_id2 as c6
      from 
        students as ref_0
            right join students as ref_1
            on ((select ttt from students3)
                   =
-- 1914785025
 (select ttt from students3)
                  )
          left join students as ref_2
            inner join students3 as ref_3
                inner join students3 as ref_4
                  left join students as ref_5
                  on (ref_4.student_id4 is NULL)
                on (ref_3.xxxxxxxx !=
-- 1355298051
 ref_4.xxxxxxxx)
              right join students as ref_6
                inner join students3 as ref_7
                on (ref_6.student_id is not NULL)
              on (ref_3.student_id4 >=
-- 27572960
 ref_3.xxxxxxxx)
            on (ref_4.ttt ||
-- 130720490
 ref_3.ttt)
          on ((1<>1))
      where EXISTS (
        select  
            ref_3.ttt as c0
          from 
            students3 as ref_8
          where ref_7.ttt /
-- 1122977962
 95)) as subq_0
where (subq_0.c6 is NULL) 
  or (subq_0.c0 LIKE
-- 1848628006
 VALUES
-- 1896589954
(
      subq_0.c4))