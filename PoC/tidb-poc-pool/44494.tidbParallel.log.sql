select  
  ref_2.ttt as c0, 
  ref_5.student_id3 as c1, 
  ref_1.ttt as c2, 
  (select student_id4 from students3)
     as c3, 
  ref_1.xxxxxxxx as c4, 
  ref_5.student_id as c5
from 
  students3 as ref_0
          inner join students3 as ref_1
            inner join students3 as ref_2
            on (ref_1.ttt LIKE
-- 596465195
 ref_1.ttt)
          on (ref_0.ttt <
-- 1349247299
 ref_1.student_id4)
        inner join students3 as ref_3
        on ((ref_1.xxxxxxxx is NULL) 
            and (ref_3.student_id4 /
-- 1570667748
 ref_3.student_id4))
      left join (select  
            ref_4.xxxxxxxx as c0, 
            ref_4.xxxxxxxx as c1, 
            (select student_id from students)
               as c2
          from 
            students3 as ref_4
          where (ref_4.student_id4 <=
-- 1351554236
 ref_4.xxxxxxxx) 
            or ((select student_id4 from students3)
                 |
-- 1590968698
 ref_4.student_id4)) as subq_0
      on (ref_1.xxxxxxxx = subq_0.c0 )
    left join students as ref_5
    on ((1<>1))
where ref_5.student_id2 <>
-- 776086290
 VALUES
-- 1017314028
(
    ref_1.ttt)