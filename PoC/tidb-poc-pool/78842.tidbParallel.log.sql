select  
  subq_0.c1 as c0, 
  (select student_id3 from students)
     as c1, 
  case when subq_0.c0 AND
-- 335322394
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
     as c2, 
  subq_0.c0 as c3, 
  subq_0.c1 as c4
from 
  (select  
        ref_1.ttt as c0, 
        case when (1<>1) then ref_0.student_id3 else ref_0.student_id3 end
           as c1
      from 
        students as ref_0
            inner join students3 as ref_1
            on ((1=1))
          right join students as ref_2
          on ((null *
-- 1769130908
 ref_1.xxxxxxxx) 
              or (ref_1.student_id4 <=
-- 1909757532
 ref_1.student_id4))
      where ref_1.ttt /
-- 629248671
 VALUES
-- 691531229
(
          ref_2.student_id3)) as subq_0
where (select student_id4 from students3)
     !=
-- 376291125
 case when EXISTS (
      select  
          ref_3.student_id2 as c0, 
          ref_3.student_id as c1, 
          84 as c2, 
          subq_0.c1 as c3, 
          (select xxxxxxxx from students3)
             as c4, 
          (select student_id3 from students)
             as c5, 
          ref_4.student_id2 as c6, 
          ref_4.student_id as c7, 
          ref_3.student_id as c8
        from 
          students as ref_3
            left join students as ref_4
            on ((1=1))
        where subq_0.c0 MOD
-- 1682613748
 ref_3.student_id2) then subq_0.c0 else subq_0.c0 end
    