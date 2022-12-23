select  
  subq_1.c1 as c0
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.xxxxxxxx as c1
        from 
          students3 as ref_0
        where ((EXISTS (
              select  
                  79 as c0, 
                  ref_0.student_id4 as c1, 
                  (select student_id3 from students)
                     as c2, 
                  ref_0.ttt as c3
                from 
                  students3 as ref_1
                where (1=1))) 
            or ((1=1))) 
          or (ref_0.ttt |
-- 1894519218
 ref_0.ttt)) as subq_0
    right join (select  
          ref_2.student_id4 as c0, 
          ref_2.xxxxxxxx as c1, 
          ref_2.xxxxxxxx as c2, 
          ref_2.xxxxxxxx as c3, 
          ref_2.student_id4 as c4
        from 
          students3 as ref_2
        where (select student_id3 from students)
             is NULL) as subq_1
    on (((subq_0.c1 is not NULL) 
          or (subq_1.c4 >=
-- 1277849958
 null)) 
        and ((((select ttt from students3)
                 MOD
-- 847228023
 subq_1.c0) 
            or ((subq_1.c2 <>
-- 1562402336
 subq_1.c1) 
              and (null MOD
-- 847228023
 subq_1.c0))) 
          or (null LIKE
-- 1433102829
 subq_1.c4)))
where (case when (((select student_id3 from students)
               is NULL) 
          and (subq_1.c4 OR
-- 826047641
 subq_0.c1)) 
        or (subq_1.c4 LIKE
-- 328298285
 (select ttt from students3)
            ) then case when subq_0.c0 &
-- 943947739
 (select ttt from students3)
             then (select ttt from students3)
           else (select ttt from students3)
           end
         else case when subq_0.c0 &
-- 943947739
 (select ttt from students3)
             then (select ttt from students3)
           else (select ttt from students3)
           end
         end
       OR
-- 318561886
 VALUES
-- 1675439379
(
      subq_0.c1)) 
  and ((1=1))