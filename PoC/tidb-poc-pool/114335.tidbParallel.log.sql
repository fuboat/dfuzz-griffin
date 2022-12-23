select  
  subq_0.c0 as c0
from 
  (select  
          case when (1<>1) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
             as c0
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx is NULL) as subq_0
    inner join (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id as c1, 
          ref_1.student_id2 as c2, 
          VALUES
-- 1194893451
(
            ref_1.student_id3) as c3
        from 
          students as ref_1
            right join students as ref_2
            on ((select ttt from students3)
                   AND
-- 902814195
 (select ttt from students3)
                  )
        where ref_2.student_id3 is NULL) as subq_1
    on ((1=1))
where EXISTS (
  select  
      subq_1.c2 as c0, 
      ref_3.ttt as c1, 
      ref_3.student_id4 as c2, 
      ref_3.ttt as c3
    from 
      students3 as ref_3
    where subq_1.c3 <>
-- 677013029
 subq_1.c0)