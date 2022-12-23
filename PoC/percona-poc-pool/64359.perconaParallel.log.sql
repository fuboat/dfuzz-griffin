select  
  subq_1.c3 as c0, 
  case when nullif(null,
        MBRCovers
-- 766090164
(
          subq_1.c0,
          (select xxxxxxxx from students3)
            )) ||
-- 973789087
 subq_1.c1 then subq_1.c1 else subq_1.c1 end
     as c1, 
  80 as c2, 
  subq_1.c3 as c3
from 
  (select  
        (select student_id2 from students)
           as c0, 
        subq_0.c0 as c1, 
        subq_0.c9 as c2, 
        subq_0.c4 as c3, 
        subq_0.c11 as c4, 
        subq_0.c7 as c5, 
        case when EXISTS (
            select  
                ref_1.student_id3 as c0, 
                ref_1.student_id2 as c1
              from 
                students as ref_1
              where subq_0.c9 %
-- 1166484847
 ref_1.student_id) then (select student_id3 from students)
             else (select student_id3 from students)
             end
           as c6
      from 
        (select  
              ref_0.ttt as c0, 
              ref_0.xxxxxxxx as c1, 
              ref_0.ttt as c2, 
              ref_0.ttt as c3, 
              ref_0.student_id4 as c4, 
              ref_0.ttt as c5, 
              ref_0.ttt as c6, 
              ref_0.ttt as c7, 
              ref_0.student_id4 as c8, 
              (select ttt from students3)
                 as c9, 
              ref_0.ttt as c10, 
              ref_0.student_id4 as c11
            from 
              students3 as ref_0
            where null MOD
-- 632924827
 null) as subq_0
      where subq_0.c3 &
-- 1858467258
 subq_0.c4) as subq_1
where ((select ttt from students3)
       is NULL) 
  or (coalesce(null,
      (select xxxxxxxx from students3)
        ) >
-- 1505534108
 subq_1.c2)