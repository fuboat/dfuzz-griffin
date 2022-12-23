select  
  subq_0.c2 as c0, 
  subq_1.c2 as c1, 
  subq_0.c2 as c2, 
  subq_0.c0 as c3, 
  ref_3.student_id3 as c4, 
  case when (select student_id4 from students3)
         >=
-- 1421794919
 subq_0.c1 then ref_3.student_id2 else ref_3.student_id2 end
     as c5, 
  subq_1.c5 as c6, 
  subq_1.c1 as c7, 
  ref_3.student_id3 as c8, 
  subq_0.c3 as c9
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.student_id4 as c1, 
          ref_0.student_id4 as c2, 
          ref_0.xxxxxxxx as c3, 
          ref_0.ttt as c4
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx >
-- 490371616
 ref_0.xxxxxxxx) as subq_0
    inner join (select  
            ref_2.ttt as c0, 
            ref_1.student_id4 as c1, 
            ref_2.ttt as c2, 
            ref_2.student_id4 as c3, 
            ref_2.ttt as c4, 
            ref_1.xxxxxxxx as c5
          from 
            students3 as ref_1
              inner join students3 as ref_2
              on (ref_2.ttt is not NULL)
          where ref_2.xxxxxxxx is not NULL) as subq_1
      left join students as ref_3
      on ((subq_1.c5 <=
-- 285884625
 subq_1.c4) 
          and ((1=1)))
    on (subq_0.c3 = subq_1.c5 )
where subq_0.c4 MOD
-- 740165329
 VALUES
-- 641988085
(
    ref_3.student_id)