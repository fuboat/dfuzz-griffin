select  
  (select student_id3 from students)
     as c0, 
  case when subq_0.c1 |
-- 74552805
 subq_0.c0 then (select student_id from students)
       else (select student_id from students)
       end
     as c1, 
  ref_2.ttt as c2, 
  94 as c3
from 
  students as ref_0
          left join students3 as ref_1
          on ((ref_1.student_id4 is not NULL) 
              and ((ref_1.student_id4 MOD
-- 2016764524
 ref_1.ttt) 
                or (ref_1.xxxxxxxx >=
-- 767066249
 ref_0.student_id)))
        inner join students3 as ref_2
        on (ref_0.student_id2 = ref_2.student_id4 )
      right join (select  
            ref_3.xxxxxxxx as c0, 
            (select xxxxxxxx from students3)
               as c1, 
            ref_3.student_id4 as c2, 
            ref_3.student_id4 as c3, 
            (select student_id4 from students3)
               as c4
          from 
            students3 as ref_3
          where ref_3.xxxxxxxx !=
-- 336465782
 ref_3.ttt) as subq_0
      on ((ref_1.xxxxxxxx is NULL) 
          or (78 LIKE
-- 2416949
 88))
    left join students as ref_4
    on (ref_0.student_id3 = ref_4.student_id )
where ((ref_0.student_id2 is not NULL) 
    and (ref_4.student_id XOR
-- 470591100
 VALUES
-- 998171884
(
        ref_2.ttt))) 
  or (ref_2.ttt *
-- 200747796
 subq_0.c1)