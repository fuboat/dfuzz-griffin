select  
  subq_0.c0 as c0, 
  nullif(ref_2.ttt,
    ref_2.ttt) as c1, 
  case when ref_2.ttt >=
-- 686215406
 WEEK
-- 2074278023
(
        subq_0.c0,
        ref_2.ttt) then case when (select ttt from students3)
           %
-- 1613263589
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
       else case when (select ttt from students3)
           %
-- 1613263589
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
       end
     as c2, 
  SHA2
-- 2060448761
(
    ref_2.ttt,
    ref_2.student_id4) as c3, 
  subq_0.c0 as c4
from 
  (select  
          ref_1.student_id2 as c0
        from 
          students3 as ref_0
            left join students as ref_1
            on ((ref_1.student_id2 &
-- 1022055332
 ref_0.xxxxxxxx) 
                and (((1<>1)) 
                  and (ref_0.xxxxxxxx <>
-- 1929015271
 ref_0.ttt)))
        where ref_1.student_id is NULL) as subq_0
    left join students3 as ref_2
    on (ref_2.xxxxxxxx LIKE
-- 1329811733
 ref_2.xxxxxxxx)
where ref_2.ttt %
-- 1613263589
 VALUES
-- 572597864
(
    ref_2.ttt)