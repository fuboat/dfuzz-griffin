select  
  (select student_id from students)
     as c0, 
  subq_0.c1 as c1, 
  subq_0.c3 as c2, 
  subq_0.c6 as c3, 
  (select ttt from students3)
     as c4, 
  subq_0.c1 as c5, 
  subq_0.c6 as c6, 
  subq_0.c6 as c7, 
  subq_0.c2 as c8
from 
  (select  
        ref_1.ttt as c0, 
        (select student_id2 from students)
           as c1, 
        ref_1.ttt as c2, 
        (select ttt from students3)
           as c3, 
        33 as c4, 
        ref_0.student_id3 as c5, 
        VALUES
-- 332682669
(
          ref_0.student_id3) as c6, 
        ref_0.student_id as c7
      from 
        students as ref_0
          left join students3 as ref_1
          on (ref_0.student_id2 = ref_1.student_id4 )
      where case when EXISTS (
            select  
                ref_1.xxxxxxxx as c0
              from 
                students as ref_2
              where ref_1.ttt *
-- 378409503
 ref_1.ttt) then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
           XOR
-- 553160358
 null) as subq_0
where JSON_OBJECT
-- 533424260
(
    (select ttt from students3)
      ,
    case when subq_0.c7 XOR
-- 1152645729
 subq_0.c2 then subq_0.c6 else subq_0.c6 end
      ) OR
-- 159473059
 null