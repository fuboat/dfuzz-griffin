select  
  ref_0.student_id3 as c0
from 
  students as ref_0
    left join (select  
          ref_1.student_id4 as c0, 
          (select student_id2 from students)
             as c1, 
          ref_1.xxxxxxxx as c2, 
          case when EXISTS (
              select  
                  ref_2.student_id3 as c0, 
                  ref_2.student_id2 as c1, 
                  ref_2.student_id2 as c2, 
                  ref_2.student_id as c3, 
                  ref_2.student_id2 as c4
                from 
                  students as ref_2
                where ref_1.student_id4 is NULL) then ref_1.student_id4 else ref_1.student_id4 end
             as c3, 
          (select ttt from students3)
             as c4, 
          ref_1.student_id4 as c5, 
          (select ttt from students3)
             as c6, 
          ref_1.student_id4 as c7, 
          case when (ref_1.xxxxxxxx ||
-- 1034422124
 ref_1.ttt) 
              or (ref_1.xxxxxxxx is NULL) then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
             as c8, 
          ref_1.ttt as c9
        from 
          students3 as ref_1
        where ref_1.student_id4 |
-- 1711081283
 ref_1.ttt) as subq_0
    on ((1<>1))
where VALUES
-- 419795180
(
    subq_0.c1) >=
-- 1803703534
 subq_0.c4