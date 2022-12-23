select  
  ref_1.xxxxxxxx as c0, 
  ref_0.student_id2 as c1, 
  subq_0.c6 as c2, 
  ref_1.ttt as c3, 
  ref_1.ttt as c4, 
  (select student_id3 from students)
     as c5, 
  subq_0.c0 as c6
from 
  students as ref_0
    left join students3 as ref_1
      inner join (select  
            ref_2.student_id2 as c0, 
            ref_3.student_id2 as c1, 
            ref_3.student_id3 as c2, 
            ref_3.student_id2 as c3, 
            ref_3.student_id3 as c4, 
            ref_2.student_id as c5, 
            ref_3.student_id3 as c6, 
            ref_3.student_id as c7, 
            ref_2.student_id2 as c8, 
            ref_3.student_id2 as c9, 
            ref_2.student_id2 as c10, 
            ref_2.student_id as c11
          from 
            students as ref_2
              right join students as ref_3
              on (null &
-- 1052646493
 ref_3.student_id)
          where EXISTS (
            select  
                ref_4.student_id as c0, 
                ref_2.student_id as c1, 
                ref_2.student_id as c2, 
                ref_4.student_id2 as c3, 
                ref_3.student_id3 as c4, 
                (select student_id from students)
                   as c5, 
                ref_3.student_id as c6
              from 
                students as ref_4
              where (ref_4.student_id3 /
-- 506059129
 null) 
                or (ref_3.student_id is NULL))) as subq_0
      on (ref_1.ttt %
-- 240094112
 subq_0.c5)
    on (ref_1.ttt LIKE
-- 1067604223
 ref_1.xxxxxxxx)
where ref_1.xxxxxxxx LIKE
-- 91464932
 case when ((ref_1.ttt <=
-- 958942307
 ref_1.ttt) 
        and (VALUES
-- 1357953447
(
            ref_1.ttt) OR
-- 2134627803
 ref_1.xxxxxxxx)) 
      and (ref_1.xxxxxxxx /
-- 229713172
 subq_0.c2) then subq_0.c7 else subq_0.c7 end
    