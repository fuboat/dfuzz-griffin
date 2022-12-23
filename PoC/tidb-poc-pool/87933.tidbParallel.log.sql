select  
  case when case when EXISTS (
          select  
              ref_0.student_id4 as c0, 
              subq_0.c5 as c1, 
              subq_0.c7 as c2, 
              subq_0.c2 as c3, 
              ref_2.student_id4 as c4
            from 
              students3 as ref_2
            where ref_0.xxxxxxxx is NULL) then ref_0.student_id4 else ref_0.student_id4 end
         is NULL then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
     as c0, 
  subq_0.c5 as c1, 
  subq_0.c5 as c2, 
  ref_0.xxxxxxxx as c3, 
  subq_0.c6 as c4
from 
  students3 as ref_0
    right join (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id3 as c1, 
          ref_1.student_id2 as c2, 
          ref_1.student_id3 as c3, 
          ref_1.student_id as c4, 
          case when (1<>1) then ref_1.student_id else ref_1.student_id end
             as c5, 
          ref_1.student_id as c6, 
          ref_1.student_id2 as c7
        from 
          students as ref_1
        where ref_1.student_id3 is NULL) as subq_0
    on ((subq_0.c3 ||
-- 1622453485
 ref_0.ttt) 
        or ((1=1)))
where ref_0.xxxxxxxx >
-- 445173738
 VALUES
-- 1337178684
(
    ref_0.xxxxxxxx)