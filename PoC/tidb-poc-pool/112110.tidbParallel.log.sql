select  
  subq_0.c5 as c0, 
  subq_0.c2 as c1, 
  subq_0.c1 as c2, 
  subq_0.c4 as c3, 
  subq_0.c3 as c4, 
  coalesce(subq_0.c5,
    subq_0.c5) as c5, 
  subq_0.c1 as c6, 
  nullif(subq_0.c0,
    subq_0.c6) as c7
from 
  (select  
        ref_4.student_id2 as c0, 
        24 as c1, 
        ref_2.student_id as c2, 
        ref_0.student_id2 as c3, 
        ref_1.student_id2 as c4, 
        VALUES
-- 256035374
(
          ref_3.xxxxxxxx) as c5, 
        ref_0.student_id as c6
      from 
        students as ref_0
            right join students as ref_1
            on ((1=1))
          left join students as ref_2
              inner join students3 as ref_3
              on (ref_3.ttt %
-- 1644693634
 ref_3.ttt)
            left join students as ref_4
            on (ref_2.student_id = ref_4.student_id )
          on (ref_0.student_id3 is not NULL)
      where ref_2.student_id3 is NULL) as subq_0
where subq_0.c5 <=
-- 1578874427
 case when null >
-- 1927874975
 subq_0.c3 then (select ttt from students3)
       else (select ttt from students3)
       end
    