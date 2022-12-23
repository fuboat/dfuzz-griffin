select  
  ref_0.student_id2 as c0, 
  subq_0.c4 as c1
from 
  students as ref_0
    left join (select  
          2 as c0, 
          case when ref_1.student_id2 &
-- 872779705
 ref_1.student_id2 then ref_1.student_id3 else ref_1.student_id3 end
             as c1, 
          ref_1.student_id as c2, 
          ref_1.student_id as c3, 
          ref_1.student_id3 as c4, 
          ref_1.student_id as c5, 
          ref_1.student_id3 as c6
        from 
          students as ref_1
        where ref_1.student_id3 <>
-- 1188054990
 (select ttt from students3)
            ) as subq_0
    on (subq_0.c6 is NULL)
where coalesce(subq_0.c6,
    ref_0.student_id3) OR
-- 1720065891
 case when (VALUES
-- 2012287537
(
          subq_0.c0) !=
-- 1453801203
 (select ttt from students3)
          ) 
      or (case when subq_0.c4 %
-- 335743980
 subq_0.c6 then case when ref_0.student_id3 <=
-- 130623136
 (select ttt from students3)
                 then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when ref_0.student_id3 <=
-- 130623136
 (select ttt from students3)
                 then (select ttt from students3)
               else (select ttt from students3)
               end
             end
           <>
-- 2135619633
 TIME_FORMAT
-- 1264778033
(
          (select xxxxxxxx from students3)
            ,
          ref_0.student_id3)) then (select ttt from students3)
       else (select ttt from students3)
       end
    