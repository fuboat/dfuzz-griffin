select  
  subq_0.c0 as c0, 
  subq_0.c6 as c1, 
  subq_0.c6 as c2
from 
  (select  
        ref_0.student_id3 as c0, 
        ref_3.student_id2 as c1, 
        ref_5.student_id3 as c2, 
        case when (ref_6.xxxxxxxx ||
-- 214837886
 ref_1.xxxxxxxx) 
            or (ref_3.student_id <
-- 1570784101
 ref_1.xxxxxxxx) then ref_3.student_id else ref_3.student_id end
           as c3, 
        ref_2.student_id2 as c4, 
        ref_4.student_id3 as c5, 
        VALUES
-- 844988156
(
          ref_1.xxxxxxxx) as c6, 
        ref_1.ttt as c7, 
        ref_6.xxxxxxxx as c8
      from 
        students as ref_0
              left join students3 as ref_1
              on ((1=1))
            inner join students as ref_2
            on (ref_0.student_id = ref_2.student_id )
          right join students as ref_3
              left join students as ref_4
              on ((select xxxxxxxx from students3)
                     =
-- 1384011079
 ref_3.student_id3)
            inner join students as ref_5
              right join students3 as ref_6
              on (ref_6.xxxxxxxx is not NULL)
            on (ref_5.student_id |
-- 314219929
 ref_6.xxxxxxxx)
          on (ref_6.xxxxxxxx MOD
-- 1053479870
 ref_6.ttt)
      where ref_2.student_id3 <
-- 2001910442
 85) as subq_0
where subq_0.c7 XOR
-- 1869050415
 subq_0.c6