select  
  subq_0.c0 as c0
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.student_id4 as c1, 
          ref_0.student_id4 as c2
        from 
          students3 as ref_0
        where (select xxxxxxxx from students3)
             ^
-- 427355115
 ref_0.xxxxxxxx) as subq_0
    left join students3 as ref_1
    on (((1=1)) 
        or (((1=1)) 
          or (subq_0.c0 |
-- 1605539862
 null)))
where case when (ref_1.ttt !=
-- 1957747793
 ref_1.student_id4) 
      or (ref_1.ttt <=
-- 740759355
 ref_1.ttt) then case when subq_0.c1 is not NULL then VALUES
-- 425380177
(
        ref_1.ttt) else VALUES
-- 425380177
(
        ref_1.ttt) end
       else case when subq_0.c1 is not NULL then VALUES
-- 425380177
(
        ref_1.ttt) else VALUES
-- 425380177
(
        ref_1.ttt) end
       end
     LIKE
-- 70636429
 ref_1.xxxxxxxx