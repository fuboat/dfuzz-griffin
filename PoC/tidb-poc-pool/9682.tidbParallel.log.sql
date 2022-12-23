select  
  subq_0.c5 as c0
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.ttt as c2, 
          ref_0.student_id4 as c3, 
          ref_0.xxxxxxxx as c4, 
          ref_0.student_id4 as c5, 
          ref_0.xxxxxxxx as c6, 
          ref_0.ttt as c7, 
          ref_0.xxxxxxxx as c8, 
          (select student_id4 from students3)
             as c9, 
          ref_0.xxxxxxxx as c10, 
          ref_0.student_id4 as c11, 
          ref_0.student_id4 as c12, 
          ref_0.ttt as c13, 
          ref_0.xxxxxxxx as c14, 
          ref_0.xxxxxxxx as c15
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx <>
-- 625032172
 ref_0.student_id4) as subq_0
    right join (select  
          ref_2.student_id4 as c0, 
          77 as c1, 
          ref_5.student_id3 as c2, 
          ref_1.student_id2 as c3, 
          ref_1.student_id3 as c4, 
          case when ((ref_5.student_id *
-- 1760243555
 ref_4.student_id4) 
                and (ref_2.xxxxxxxx =
-- 1635905385
 ref_4.xxxxxxxx)) 
              or ((1=1)) then ref_4.xxxxxxxx else ref_4.xxxxxxxx end
             as c5, 
          ref_5.student_id3 as c6, 
          ref_5.student_id as c7, 
          ref_2.xxxxxxxx as c8
        from 
          students as ref_1
            inner join students3 as ref_2
              right join students3 as ref_3
                left join students3 as ref_4
                  left join students as ref_5
                  on (ref_5.student_id2 =
-- 1756915667
 ref_4.ttt)
                on ((select student_id from students)
                       ||
-- 1124311574
 ref_4.ttt)
              on (((ref_5.student_id2 ||
-- 703550253
 ref_5.student_id) 
                    or ((ref_3.xxxxxxxx <>
-- 1057418418
 ref_4.ttt) 
                      and ((1<>1)))) 
                  or (ref_3.student_id4 OR
-- 1748806355
 ref_2.xxxxxxxx))
            on (73 &&
-- 822890675
 ref_2.xxxxxxxx)
        where ref_2.ttt is NULL) as subq_1
    on (subq_0.c8 = subq_1.c5 )
where subq_0.c2 >=
-- 1737518944
 VALUES
-- 6555366
(
    subq_0.c7)