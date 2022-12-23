select  
  concat
-- 174305058
(
    subq_0.c0,
    subq_1.c2) as c0, 
  RIGHT
-- 2031004039
(
    subq_1.c2,
    subq_1.c2) as c1, 
  subq_0.c0 as c2, 
  subq_1.c4 as c3
from 
  (select  
          32 as c0
        from 
          students as ref_0
            left join students3 as ref_1
            on ((ref_1.xxxxxxxx OR
-- 1541027284
 ref_1.ttt) 
                or (ref_1.ttt <>
-- 1973387981
 ref_1.ttt))
        where VALUES
-- 1851329519
(
            ref_1.xxxxxxxx) LIKE
-- 672655340
 ref_1.student_id4) as subq_0
    inner join (select  
          4 as c0, 
          96 as c1, 
          ref_2.ttt as c2, 
          ref_2.xxxxxxxx as c3, 
          ref_2.ttt as c4
        from 
          students3 as ref_2
        where ref_2.ttt is not NULL) as subq_1
    on ((66 is NULL) 
        or (subq_1.c1 <=
-- 552473416
 subq_1.c2))
where subq_1.c3 LIKE
-- 672655340
 subq_0.c0