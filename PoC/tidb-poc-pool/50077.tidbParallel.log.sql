select  
  nullif(subq_0.c0,
    subq_0.c2) as c0, 
  subq_0.c1 as c1, 
  subq_0.c4 as c2, 
  subq_0.c2 as c3, 
  subq_0.c1 as c4, 
  case when subq_0.c3 >
-- 717637040
 case when case when subq_0.c1 >
-- 1556658347
 subq_0.c0 then null else null end
             *
-- 1988967060
 null then INET_ATON
-- 86926591
(
          subq_0.c2) else INET_ATON
-- 86926591
(
          subq_0.c2) end
         then subq_0.c3 else subq_0.c3 end
     as c5
from 
  (select  
        ref_1.student_id3 as c0, 
        ref_0.xxxxxxxx as c1, 
        ref_0.student_id4 as c2, 
        ref_2.student_id4 as c3, 
        ref_1.student_id3 as c4
      from 
        students3 as ref_0
          left join students as ref_1
            right join students3 as ref_2
            on ((ref_2.xxxxxxxx is not NULL) 
                and ((ref_2.xxxxxxxx /
-- 1410151948
 ref_2.ttt) 
                  or ((1<>1))))
          on (ref_2.xxxxxxxx <>
-- 346212866
 ref_0.ttt)
      where ref_1.student_id2 <
-- 2111080261
 VALUES
-- 1275803427
(
          ref_2.xxxxxxxx)) as subq_0
where (subq_0.c1 !=
-- 1767261420
 subq_0.c0) 
  or (subq_0.c3 &
-- 56054364
 PERIOD_DIFF
-- 588824910
(
      subq_0.c1,
      case when case when subq_0.c1 MOD
-- 1921633998
 null then null else null end
             ||
-- 1683955381
 (select ttt from students3)
             then subq_0.c1 else subq_0.c1 end
        ))