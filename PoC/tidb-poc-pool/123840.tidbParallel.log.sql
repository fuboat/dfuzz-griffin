select  
  (select ttt from students3)
     as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  (select student_id3 from students)
     as c3, 
  subq_0.c3 as c4
from 
  (select  
        ref_0.student_id3 as c0, 
        case when null XOR
-- 1538545323
 ref_2.xxxxxxxx then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
           as c1, 
        39 as c2, 
        repeat
-- 286936952
(
          ref_1.xxxxxxxx,
          ref_2.xxxxxxxx) as c3
      from 
        students as ref_0
            right join students3 as ref_1
            on (ref_1.ttt ^
-- 799009241
 ref_1.xxxxxxxx)
          left join students3 as ref_2
          on (ref_0.student_id3 /
-- 685549484
 ref_0.student_id2)
      where ref_1.xxxxxxxx is not NULL) as subq_0
where ((null LIKE
-- 1226064959
 subq_0.c1) 
    or (VALUES
-- 691531229
(
        subq_0.c0) MOD
-- 142611409
 (select ttt from students3)
        )) 
  or (subq_0.c2 XOR
-- 1353968635
 subq_0.c3)