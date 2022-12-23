select  
  case when ((select student_id4 from students3)
           *
-- 1760243555
 ref_4.xxxxxxxx) 
      and (EXISTS (
        select  
            ref_2.student_id as c0, 
            ref_11.ttt as c1, 
            ref_5.ttt as c2, 
            ref_0.student_id4 as c3, 
            ref_0.student_id4 as c4, 
            (select student_id3 from students)
               as c5, 
            ref_8.student_id as c6, 
            (select student_id from students)
               as c7, 
            ref_8.student_id2 as c8, 
            (select xxxxxxxx from students3)
               as c9
          from 
            students3 as ref_12
          where ref_7.xxxxxxxx ||
-- 1909850543
 (select student_id from students)
              )) then ref_8.student_id else ref_8.student_id end
     as c0, 
  ref_1.xxxxxxxx as c1, 
  ref_3.student_id3 as c2, 
  (select xxxxxxxx from students3)
     as c3, 
  ref_5.student_id4 as c4, 
  ref_0.ttt as c5, 
  ref_4.xxxxxxxx as c6, 
  (select xxxxxxxx from students3)
     as c7
from 
  students3 as ref_0
        inner join students3 as ref_1
          left join students as ref_2
            inner join students as ref_3
              inner join students3 as ref_4
              on (ref_4.ttt is NULL)
            on (ref_4.xxxxxxxx LIKE
-- 655495367
 (select xxxxxxxx from students3)
                  )
          on (ref_2.student_id3 !=
-- 1303455736
 ref_1.xxxxxxxx)
        on (ref_4.xxxxxxxx !=
-- 233665123
 ref_2.student_id2)
      inner join students3 as ref_5
          inner join students3 as ref_6
          on ((ref_6.ttt >=
-- 822262754
 ref_5.student_id4) 
              or (ref_5.xxxxxxxx =
-- 619054081
 ref_5.xxxxxxxx))
        left join students3 as ref_7
            inner join students as ref_8
            on ((1<>1))
          inner join (select  
                ref_10.student_id as c0
              from 
                students3 as ref_9
                  inner join students as ref_10
                  on (ref_9.xxxxxxxx LIKE
-- 1503885238
 (select student_id from students)
                        )
              where (1=1)) as subq_0
          on (ref_7.xxxxxxxx |
-- 488663950
 ref_7.xxxxxxxx)
        on (ref_5.student_id4 <
-- 601385644
 ref_8.student_id3)
      on (VALUES
-- 335635625
(
            ref_0.xxxxxxxx) !=
-- 1726956429
 ref_7.ttt)
    right join students3 as ref_11
    on (ref_0.xxxxxxxx MOD
-- 2004504234
 ref_11.ttt)
where (EXP
-- 1390387708
(
      ref_5.xxxxxxxx) is not NULL) 
  or (ref_8.student_id2 !=
-- 1967513926
 case when (select student_id from students)
           is not NULL then (select student_id from students)
         else (select student_id from students)
         end
      )