select  
  ref_2.student_id2 as c0, 
  subq_0.c1 as c1
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id3 as c2, 
          86 as c3, 
          ref_1.xxxxxxxx as c4, 
          ref_1.xxxxxxxx as c5, 
          ref_0.student_id2 as c6
        from 
          students as ref_0
            left join students3 as ref_1
            on ((ref_0.student_id3 &
-- 613418791
 ref_1.ttt) 
                or ((1=1)))
        where ref_1.student_id4 is NULL) as subq_0
    right join students as ref_2
      left join (select  
            ref_3.ttt as c0, 
            (select student_id3 from students)
               as c1, 
            33 as c2, 
            ref_3.xxxxxxxx as c3, 
            ref_3.ttt as c4, 
            ref_3.xxxxxxxx as c5, 
            (select student_id from students)
               as c6, 
            ref_3.student_id4 as c7, 
            ref_3.xxxxxxxx as c8, 
            ref_3.xxxxxxxx as c9, 
            ref_3.ttt as c10, 
            ref_3.student_id4 as c11, 
            ref_3.student_id4 as c12, 
            ref_3.xxxxxxxx as c13, 
            ref_3.ttt as c14, 
            ref_3.xxxxxxxx as c15
          from 
            students3 as ref_3
          where ref_3.ttt &
-- 1615167308
 ref_3.student_id4) as subq_1
      on ((subq_1.c0 >
-- 667495910
 subq_1.c2) 
          or (subq_1.c5 is NULL))
    on ((select ttt from students3)
           is NULL)
where VALUES
-- 1774706704
(
    subq_1.c4) =
-- 2009589844
 case when subq_1.c0 &
-- 56054364
 subq_0.c5 then subq_1.c4 else subq_1.c4 end
    