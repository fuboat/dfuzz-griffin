select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  subq_0.c0 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  nullif(subq_0.c0,
    subq_0.c0) as c6, 
  subq_0.c1 as c7, 
  nullif(subq_0.c1,
    subq_0.c1) as c8, 
  subq_0.c0 as c9, 
  case when subq_0.c0 &
-- 512596234
 null then nullif((select student_id3 from students)
        ,
      (select student_id4 from students3)
        ) else nullif((select student_id3 from students)
        ,
      (select student_id4 from students3)
        ) end
     as c10, 
  subq_0.c1 as c11, 
  subq_0.c0 as c12
from 
  (select  
        23 as c0, 
        ref_0.ttt as c1
      from 
        students3 as ref_0
          right join students3 as ref_1
          on (ref_0.xxxxxxxx %
-- 462166488
 ref_0.xxxxxxxx)
      where ref_1.ttt &
-- 807869899
 null) as subq_0
where subq_0.c1 >=
-- 1688156489
 case when ((subq_0.c0 MOD
-- 1537387453
 subq_0.c0) 
        or (subq_0.c1 OR
-- 38267737
 null)) 
      and ((1<>1)) then VALUES
-- 1220637267
(
      subq_0.c1) else VALUES
-- 1220637267
(
      subq_0.c1) end
    