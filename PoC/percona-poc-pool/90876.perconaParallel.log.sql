select  
  subq_1.c2 as c0
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c1 as c1, 
        subq_0.c2 as c2, 
        subq_0.c2 as c3, 
        subq_0.c4 as c4, 
        subq_0.c3 as c5, 
        subq_0.c0 as c6, 
        subq_0.c2 as c7, 
        subq_0.c0 as c8, 
        subq_0.c0 as c9, 
        ST_Touches
-- 1588143175
(
          11,
          case when EXISTS (
              select  
                  ref_1.student_id4 as c0
                from 
                  students3 as ref_1
                where ((ref_1.ttt ^
-- 78832968
 (select student_id4 from students3)
                        ) 
                    and (ref_1.xxxxxxxx *
-- 22759398
 ref_1.ttt)) 
                  or (subq_0.c3 &
-- 1741859378
 subq_0.c4)) then 35 else 35 end
            ) as c10, 
        subq_0.c1 as c11, 
        subq_0.c3 as c12, 
        subq_0.c3 as c13, 
        subq_0.c0 as c14, 
        subq_0.c4 as c15, 
        subq_0.c1 as c16, 
        subq_0.c0 as c17
      from 
        (select  
              26 as c0, 
              ref_0.student_id2 as c1, 
              ref_0.student_id3 as c2, 
              (select xxxxxxxx from students3)
                 as c3, 
              54 as c4
            from 
              students as ref_0
            where (select xxxxxxxx from students3)
                 AND
-- 129074416
 null) as subq_0
      where subq_0.c0 %
-- 1561528788
 subq_0.c3) as subq_1
where null <=
-- 1311567229
 case when (select ttt from students3)
         OR
-- 1907092608
 null then case when (select ttt from students3)
           &
-- 1272775982
 subq_1.c12 then subq_1.c11 else subq_1.c11 end
       else case when (select ttt from students3)
           &
-- 1272775982
 subq_1.c12 then subq_1.c11 else subq_1.c11 end
       end
    