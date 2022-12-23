select  
  subq_2.c3 as c0
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.student_id4 as c1
        from 
          students3 as ref_0
        where ((ref_0.xxxxxxxx is not NULL) 
            and (ref_0.student_id4 is not NULL)) 
          and (ref_0.student_id4 is not NULL)) as subq_0
    inner join (select  
          subq_1.c4 as c0, 
          case when EXISTS (
              select  
                  ref_2.student_id as c0, 
                  ref_2.student_id as c1, 
                  ref_2.student_id3 as c2, 
                  subq_1.c2 as c3, 
                  subq_1.c2 as c4, 
                  subq_1.c2 as c5, 
                  subq_1.c3 as c6, 
                  ref_2.student_id as c7
                from 
                  students as ref_2
                where (select xxxxxxxx from students3)
                     ||
-- 731112164
 (select ttt from students3)
                    ) then (select student_id2 from students)
               else (select student_id2 from students)
               end
             as c1, 
          subq_1.c2 as c2, 
          subq_1.c3 as c3, 
          subq_1.c0 as c4, 
          subq_1.c3 as c5, 
          (select xxxxxxxx from students3)
             as c6, 
          subq_1.c3 as c7
        from 
          (select  
                ref_1.student_id4 as c0, 
                ref_1.student_id4 as c1, 
                (select xxxxxxxx from students3)
                   as c2, 
                58 as c3, 
                ref_1.student_id4 as c4
              from 
                students3 as ref_1
              where ref_1.ttt LIKE
-- 1141583481
 (select xxxxxxxx from students3)
                  ) as subq_1
        where EXISTS (
          select  
              ref_3.student_id as c0, 
              subq_1.c0 as c1, 
              ref_3.student_id2 as c2, 
              subq_1.c0 as c3, 
              (select student_id3 from students)
                 as c4, 
              subq_1.c1 as c5, 
              subq_1.c3 as c6
            from 
              students as ref_3
            where EXISTS (
              select  
                  ref_3.student_id2 as c0
                from 
                  students as ref_4
                where ref_3.student_id3 /
-- 1486081482
 (select ttt from students3)
                    ))) as subq_2
    on (subq_2.c6 OR
-- 530079119
 subq_2.c0)
where case when null &&
-- 936779022
 nullif(null,
        nullif((select ttt from students3)
            ,
          case when subq_2.c6 ^
-- 1420701813
 subq_2.c2 then null else null end
            )) then md5
-- 770377335
(
      case when null AND
-- 1816001689
 (select ttt from students3)
             then subq_2.c3 else subq_2.c3 end
        ) else md5
-- 770377335
(
      case when null AND
-- 1816001689
 (select ttt from students3)
             then subq_2.c3 else subq_2.c3 end
        ) end
     &
-- 1123146860
 (select ttt from students3)
    