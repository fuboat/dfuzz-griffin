select  
  subq_1.c1 as c0, 
  subq_1.c2 as c1, 
  subq_1.c1 as c2, 
  FROM_DAYS
-- 1730015633
(
    case when ((null <=
-- 1798003979
 subq_1.c0) 
          or (null >
-- 1687332873
 (select ttt from students3)
              )) 
        and ((select student_id4 from students3)
             <=
-- 241769484
 (select ttt from students3)
            ) then null else null end
      ) as c3, 
  (select xxxxxxxx from students3)
     as c4
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c0 as c1, 
        subq_0.c1 as c2
      from 
        (select  
              ref_1.student_id as c0, 
              ref_0.student_id4 as c1
            from 
              students3 as ref_0
                left join students as ref_1
                on ((select xxxxxxxx from students3)
                       %
-- 466805858
 ref_0.xxxxxxxx)
            where ref_0.xxxxxxxx OR
-- 1894120867
 ref_0.xxxxxxxx) as subq_0
      where subq_0.c0 is NULL) as subq_1
where (VALUES
-- 1694978850
(
      subq_1.c1) !=
-- 469283917
 subq_1.c0) 
  and ((null >=
-- 724241990
 subq_1.c0) 
    and (subq_1.c0 MOD
-- 1921633998
 subq_1.c0))