select  
  ref_0.student_id3 as c0, 
  ref_0.student_id3 as c1, 
  ref_0.student_id2 as c2, 
  ref_0.student_id3 as c3, 
  subq_1.c3 as c4, 
  case when case when (1=1) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         ^
-- 1291554098
 (select student_id from students)
         then subq_1.c0 else subq_1.c0 end
     as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  subq_1.c5 as c8
from 
  students as ref_0
    left join (select  
            ref_1.student_id2 as c0, 
            ref_1.student_id2 as c1
          from 
            students as ref_1
          where ((1<>1)) 
            or ((select ttt from students3)
                 <=
-- 1308044878
 ref_1.student_id)) as subq_0
      inner join (select  
            ref_2.student_id3 as c0, 
            ref_4.student_id4 as c1, 
            ref_4.ttt as c2, 
            ref_4.student_id4 as c3, 
            ref_2.student_id2 as c4, 
            ref_4.student_id4 as c5, 
            ref_4.ttt as c6, 
            ref_4.ttt as c7, 
            ref_4.student_id4 as c8
          from 
            students as ref_2
              left join students as ref_3
                right join students3 as ref_4
                on (ref_4.ttt =
-- 382697713
 ref_4.ttt)
              on (ref_4.ttt >=
-- 255789528
 ref_4.xxxxxxxx)
          where ref_4.xxxxxxxx LIKE
-- 733053144
 ref_4.student_id4) as subq_1
      on ((1=1))
    on (ref_0.student_id3 = subq_0.c0 )
where VALUES
-- 1791559189
(
    subq_1.c6) &
-- 939819582
 subq_1.c2