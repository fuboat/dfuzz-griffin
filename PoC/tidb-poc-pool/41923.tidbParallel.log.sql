select  
  subq_0.c7 as c0, 
  (select xxxxxxxx from students3)
     as c1, 
  subq_0.c0 as c2, 
  subq_0.c11 as c3, 
  subq_0.c9 as c4, 
  subq_0.c12 as c5
from 
  (select  
        5 as c0, 
        ref_0.student_id4 as c1, 
        ref_1.student_id as c2, 
        case when ref_0.xxxxxxxx <
-- 1450573622
 ref_0.ttt then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
           as c3, 
        ref_0.xxxxxxxx as c4, 
        ref_1.student_id as c5, 
        ref_0.student_id4 as c6, 
        ref_1.student_id2 as c7, 
        ref_1.student_id3 as c8, 
        case when (select xxxxxxxx from students3)
               MOD
-- 1857756970
 ref_0.xxxxxxxx then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
           as c9, 
        ref_1.student_id3 as c10, 
        (select ttt from students3)
           as c11, 
        ref_0.ttt as c12, 
        ref_1.student_id as c13
      from 
        students3 as ref_0
          right join students as ref_1
          on ((1=1))
      where (ref_1.student_id3 is not NULL) 
        or (VALUES
-- 395738724
(
            ref_0.ttt) ||
-- 639806732
 ref_0.xxxxxxxx)) as subq_0
where ((1<>1)) 
  or (subq_0.c10 >
-- 630668850
 case when subq_0.c9 OR
-- 159473059
 subq_0.c4 then subq_0.c8 else subq_0.c8 end
      )