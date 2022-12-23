select  
  POW
-- 1153581734
(
    null,
    ref_1.ttt) as c0, 
  ref_1.ttt as c1, 
  ref_2.xxxxxxxx as c2, 
  ref_1.ttt as c3
from 
  (select  
            ref_0.ttt as c0, 
            ref_0.student_id4 as c1
          from 
            students3 as ref_0
          where ref_0.ttt LIKE
-- 1777080124
 ref_0.xxxxxxxx) as subq_0
      left join students3 as ref_1
        left join students3 as ref_2
        on (ref_2.student_id4 !=
-- 2115393921
 ref_2.student_id4)
      on ((ref_1.student_id4 is NULL) 
          or (ref_2.xxxxxxxx !=
-- 1170388403
 ref_2.ttt))
    inner join (select  
          5 as c0, 
          ref_3.student_id as c1, 
          ref_3.student_id as c2, 
          ref_3.student_id2 as c3, 
          ref_3.student_id2 as c4, 
          ref_3.student_id3 as c5, 
          ref_3.student_id as c6, 
          ref_3.student_id2 as c7
        from 
          students as ref_3
        where ref_3.student_id2 is not NULL) as subq_1
    on (ref_1.xxxxxxxx LIKE
-- 142611409
 TIMESTAMP
-- 432192934
(
          ref_1.ttt,
          VALUES
-- 584350766
(
            ref_2.ttt)))
where (select ttt from students3)
     &
-- 1385006734
 ref_1.xxxxxxxx