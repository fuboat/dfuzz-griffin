select  
  nullif(subq_1.c6,
    (select xxxxxxxx from students3)
      ) as c0
from 
  (select  
        subq_0.c7 as c0, 
        case when EXISTS (
            select  
                subq_0.c10 as c0, 
                ref_1.student_id as c1
              from 
                students as ref_1
              where (select xxxxxxxx from students3)
                   ^
-- 609115422
 subq_0.c0) then 58 else 58 end
           as c1, 
        subq_0.c10 as c2, 
        subq_0.c1 as c3, 
        subq_0.c0 as c4, 
        (select student_id4 from students3)
           as c5, 
        subq_0.c1 as c6, 
        subq_0.c12 as c7
      from 
        (select  
              77 as c0, 
              ref_0.xxxxxxxx as c1, 
              ref_0.student_id4 as c2, 
              ref_0.student_id4 as c3, 
              ref_0.ttt as c4, 
              ref_0.ttt as c5, 
              54 as c6, 
              ref_0.ttt as c7, 
              ref_0.student_id4 as c8, 
              ref_0.student_id4 as c9, 
              (select ttt from students3)
                 as c10, 
              ref_0.ttt as c11, 
              ref_0.student_id4 as c12
            from 
              students3 as ref_0
            where ((ref_0.xxxxxxxx |
-- 1257377355
 ref_0.xxxxxxxx) 
                or (ref_0.ttt %
-- 431028017
 ref_0.student_id4)) 
              and ((1<>1))) as subq_0
      where subq_0.c11 is NULL) as subq_1
where (subq_1.c3 AND
-- 1692532718
 subq_1.c3) 
  or (((subq_1.c6 is NULL) 
      or (subq_1.c6 <>
-- 1892616870
 subq_1.c2)) 
    and (((subq_1.c3 is NULL) 
        and (subq_1.c0 %
-- 1522743791
 subq_1.c0)) 
      and ((subq_1.c0 =
-- 2008650295
 subq_1.c2) 
        and ((subq_1.c6 %
-- 264582995
 subq_1.c2) 
          or ((1=1))))))