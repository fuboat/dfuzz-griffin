select  
  (select ttt from students3)
     as c0, 
  subq_1.c6 as c1, 
  subq_1.c8 as c2, 
  nullif(subq_1.c0,
    subq_1.c7) as c3, 
  subq_1.c8 as c4, 
  subq_1.c2 as c5
from 
  (select  
        ref_1.student_id4 as c0, 
        case when EXISTS (
            select  
                (select student_id from students)
                   as c0
              from 
                students3 as ref_2
              where subq_0.c7 XOR
-- 969375500
 (select ttt from students3)
                  ) then (select student_id3 from students)
             else (select student_id3 from students)
             end
           as c1, 
        subq_0.c11 as c2, 
        ref_1.ttt as c3, 
        ref_1.xxxxxxxx as c4, 
        subq_0.c7 as c5, 
        subq_0.c0 as c6, 
        ref_1.student_id4 as c7, 
        subq_0.c1 as c8, 
        ref_1.student_id4 as c9
      from 
        (select  
                ref_0.student_id4 as c0, 
                ref_0.ttt as c1, 
                ref_0.ttt as c2, 
                ref_0.xxxxxxxx as c3, 
                ref_0.ttt as c4, 
                ref_0.xxxxxxxx as c5, 
                ref_0.ttt as c6, 
                (select student_id3 from students)
                   as c7, 
                ref_0.student_id4 as c8, 
                ref_0.ttt as c9, 
                ref_0.xxxxxxxx as c10, 
                ref_0.xxxxxxxx as c11
              from 
                students3 as ref_0
              where ref_0.xxxxxxxx <
-- 602396222
 ref_0.xxxxxxxx) as subq_0
          inner join students3 as ref_1
          on (ref_1.ttt %
-- 1639913694
 subq_0.c2)
      where subq_0.c1 LIKE
-- 1625173381
 subq_0.c0) as subq_1
where ST_MPolyFromText
-- 217608624
(
    subq_1.c8,
    subq_1.c5) is not NULL