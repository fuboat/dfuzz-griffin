select  
  subq_1.c8 as c0
from 
  (select  
        (select student_id from students)
           as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2, 
        subq_0.c0 as c3, 
        subq_0.c0 as c4, 
        subq_0.c0 as c5, 
        case when EXISTS (
            select  
                ref_2.student_id4 as c0, 
                subq_0.c0 as c1, 
                subq_0.c0 as c2, 
                subq_0.c0 as c3, 
                ref_2.xxxxxxxx as c4, 
                ref_2.xxxxxxxx as c5, 
                ref_2.student_id4 as c6, 
                subq_0.c0 as c7, 
                subq_0.c0 as c8
              from 
                students3 as ref_2
              where ref_2.xxxxxxxx AND
-- 330195505
 (select student_id4 from students3)
                  ) then 87 else 87 end
           as c6, 
        subq_0.c0 as c7, 
        24 as c8, 
        subq_0.c0 as c9
      from 
        (select  
              (select student_id from students)
                 as c0
            from 
              students as ref_0
            where EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_0.student_id3 as c1, 
                  ref_0.student_id3 as c2, 
                  5 as c3, 
                  7 as c4
                from 
                  students as ref_1
                where (select xxxxxxxx from students3)
                     LIKE
-- 961261751
 null)) as subq_0
      where ((1=1)) 
        and (subq_0.c0 is not NULL)) as subq_1
where (case when ((select student_id from students)
             <>
-- 1283183099
 subq_1.c1) 
        or (subq_1.c5 is not NULL) then (select ttt from students3)
         else (select ttt from students3)
         end
       MOD
-- 1355624630
 (select ttt from students3)
      ) 
  and ((case when null ^
-- 609115422
 subq_1.c4 then null else null end
         XOR
-- 521619414
 89) 
    or (case when (select xxxxxxxx from students3)
             !=
-- 1104556755
 null then subq_1.c1 else subq_1.c1 end
         =
-- 1085897388
 null))