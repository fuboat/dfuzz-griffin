select  
  subq_0.c3 as c0, 
  ref_0.student_id as c1, 
  ref_0.student_id as c2, 
  ref_0.student_id2 as c3, 
  subq_0.c4 as c4, 
  case when null >=
-- 1065261921
 subq_0.c5 then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     as c5
from 
  students as ref_0
    inner join (select  
          ref_2.student_id2 as c0, 
          ref_2.student_id2 as c1, 
          (select student_id3 from students)
             as c2, 
          ref_2.student_id3 as c3, 
          ref_2.student_id3 as c4, 
          ref_1.ttt as c5
        from 
          students3 as ref_1
            right join students as ref_2
            on (ref_1.xxxxxxxx <
-- 177459948
 ref_1.student_id4)
        where (1=1)) as subq_0
    on (subq_0.c5 %
-- 1103162496
 coalesce(VALUES
-- 89439146
(
            subq_0.c5),
          case when EXISTS (
              select  
                  ref_3.student_id2 as c0, 
                  ref_3.student_id3 as c1, 
                  ref_0.student_id3 as c2
                from 
                  students as ref_3
                where ref_3.student_id3 <=
-- 1286236129
 ref_3.student_id2) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ))
where ref_0.student_id2 is NULL