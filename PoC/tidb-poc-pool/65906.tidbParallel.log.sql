select  
  subq_1.c2 as c0
from 
  (select  
        ref_3.student_id4 as c0, 
        ref_4.student_id as c1, 
        ref_2.student_id4 as c2, 
        ref_3.student_id4 as c3
      from 
        (select  
                ref_0.ttt as c0, 
                ref_0.student_id4 as c1
              from 
                students3 as ref_0
              where (1=1)) as subq_0
          inner join students as ref_1
              right join students3 as ref_2
              on (ref_2.ttt %
-- 1480423336
 ref_2.ttt)
            left join students3 as ref_3
              inner join students as ref_4
              on (ref_3.ttt MOD
-- 480636999
 ref_3.xxxxxxxx)
            on (ref_2.xxxxxxxx MOD
-- 592518589
 ref_4.student_id)
          on ((ref_3.xxxxxxxx &&
-- 131784242
 ref_3.ttt) 
              or ((subq_0.c0 ||
-- 1940451370
 subq_0.c0) 
                and ((ref_2.xxxxxxxx MOD
-- 1464793803
 ref_3.xxxxxxxx) 
                  and (ref_4.student_id2 is NULL))))
      where subq_0.c0 LIKE
-- 1970420178
 ref_3.student_id4) as subq_1
where (subq_1.c1 &&
-- 1338803123
 (select student_id4 from students3)
      ) 
  or (((null %
-- 1372628965
 subq_1.c3) 
      and (VALUES
-- 1932773725
(
          subq_1.c2) &&
-- 131784242
 null)) 
    or (subq_1.c1 is NULL))