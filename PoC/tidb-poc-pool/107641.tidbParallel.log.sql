select  
  ref_1.student_id4 as c0, 
  nullif(ref_1.xxxxxxxx,
    (select xxxxxxxx from students3)
      ) as c1, 
  ref_1.xxxxxxxx as c2, 
  case when null OR
-- 126107205
 ref_1.xxxxxxxx then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
     as c3
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id3 as c3, 
          ref_0.student_id2 as c4
        from 
          students as ref_0
        where null XOR
-- 478034945
 (select ttt from students3)
            ) as subq_0
    left join students3 as ref_1
    on (ref_1.ttt %
-- 608413784
 ref_1.xxxxxxxx)
where (ref_1.xxxxxxxx ^
-- 2004187516
 case when VALUES
-- 1942739003
(
          ref_1.xxxxxxxx) AND
-- 669908538
 ref_1.xxxxxxxx then ref_1.ttt else ref_1.ttt end
      ) 
  or (subq_0.c1 is not NULL)