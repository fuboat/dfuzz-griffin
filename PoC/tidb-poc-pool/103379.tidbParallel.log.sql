select  
  subq_0.c0 as c0, 
  (select student_id from students)
     as c1, 
  subq_0.c1 as c2, 
  subq_0.c2 as c3, 
  subq_0.c2 as c4, 
  subq_0.c0 as c5
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.student_id4 as c1, 
          ref_0.ttt as c2
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx &&
-- 1848022578
 ref_0.ttt) as subq_0
    right join (select  
          ref_1.student_id as c0
        from 
          students as ref_1
        where ref_1.student_id2 is NULL) as subq_1
    on (subq_0.c1 <
-- 465654805
 (select xxxxxxxx from students3)
          )
where (subq_0.c2 &
-- 73043227
 nullif(null,
      case when subq_0.c1 <=
-- 1929015271
 subq_0.c2 then case when (1=1) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when (1=1) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
        )) 
  or (case when (case when EXISTS (
              select  
                  subq_0.c1 as c0, 
                  subq_1.c0 as c1, 
                  ref_2.xxxxxxxx as c2, 
                  subq_0.c1 as c3
                from 
                  students3 as ref_2
                where ref_2.xxxxxxxx >
-- 959185480
 null) then null else null end
             %
-- 241428255
 subq_0.c1) 
        or (subq_0.c2 |
-- 668210423
 VALUES
-- 1416873919
(
            subq_0.c2)) then subq_1.c0 else subq_1.c0 end
       is NULL)