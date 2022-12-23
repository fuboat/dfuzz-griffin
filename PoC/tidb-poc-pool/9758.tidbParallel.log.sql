select  
  subq_0.c1 as c0
from 
  (select  
        ref_2.student_id4 as c0, 
        ref_3.student_id4 as c1, 
        ref_6.student_id2 as c2, 
        ref_3.student_id4 as c3, 
        ref_3.ttt as c4
      from 
        students3 as ref_0
          inner join students3 as ref_1
              inner join students3 as ref_2
              on (ref_1.student_id4 |
-- 1799906078
 ref_1.xxxxxxxx)
            inner join students3 as ref_3
                left join students as ref_4
                on (((ref_3.xxxxxxxx is NULL) 
                      and (ref_3.student_id4 &&
-- 376358898
 ref_3.xxxxxxxx)) 
                    or (ref_4.student_id &&
-- 1077829877
 ref_3.ttt))
              right join students as ref_5
                left join students as ref_6
                on (ref_5.student_id3 |
-- 203706802
 ref_6.student_id)
              on (ref_3.ttt ||
-- 87184889
 ref_3.xxxxxxxx)
            on (ref_5.student_id2 <
-- 1316840588
 ref_6.student_id3)
          on (ref_2.ttt is not NULL)
      where ref_6.student_id LIKE
-- 1543891187
 ref_2.ttt) as subq_0
where subq_0.c2 AND
-- 795959058
 case when (subq_0.c1 /
-- 914576914
 null) 
      and (subq_0.c4 =
-- 2140735740
 VALUES
-- 952011763
(
          subq_0.c4)) then case when (1=1) then null else null end
       else case when (1=1) then null else null end
       end
    