select  
  subq_0.c6 as c0, 
  subq_0.c7 as c1
from 
  (select  
        case when (((1=1)) 
              or (ref_0.student_id is NULL)) 
            and ((select ttt from students3)
                 ||
-- 435889744
 null) then ref_1.student_id3 else ref_1.student_id3 end
           as c0, 
        ref_1.student_id2 as c1, 
        ref_0.student_id3 as c2, 
        ref_0.student_id2 as c3, 
        14 as c4, 
        ref_1.student_id as c5, 
        ref_1.student_id as c6, 
        ref_1.student_id3 as c7, 
        (select ttt from students3)
           as c8, 
        ref_0.student_id3 as c9, 
        ref_1.student_id2 as c10, 
        ref_0.student_id3 as c11, 
        ref_0.student_id3 as c12, 
        (select student_id from students)
           as c13, 
        (select ttt from students3)
           as c14, 
        ref_0.student_id2 as c15, 
        ref_0.student_id2 as c16, 
        ref_1.student_id2 as c17, 
        ref_0.student_id as c18, 
        ref_0.student_id2 as c19
      from 
        students as ref_0
          left join students as ref_1
          on (ref_0.student_id2 = ref_1.student_id )
      where (((select xxxxxxxx from students3)
               =
-- 1414829150
 null) 
          or ((select ttt from students3)
               &&
-- 317097467
 null)) 
        or (ref_1.student_id2 |
-- 2004187516
 VALUES
-- 280707300
(
            ref_1.student_id3))) as subq_0
where (subq_0.c0 =
-- 382697713
 subq_0.c2) 
  or ((select xxxxxxxx from students3)
       ^
-- 773319847
 (select xxxxxxxx from students3)
      )