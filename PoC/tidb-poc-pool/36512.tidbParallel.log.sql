select  
  BENCHMARK
-- 1160423280
(
    SLEEP
-- 135854584
(
      (select ttt from students3)
        ),
    53) as c0, 
  subq_0.c2 as c1, 
  subq_0.c5 as c2, 
  (select ttt from students3)
     as c3, 
  case when subq_0.c1 is not NULL then (select student_id from students)
       else (select student_id from students)
       end
     as c4, 
  subq_0.c0 as c5, 
  coalesce(subq_0.c2,
    (select student_id4 from students3)
      ) as c6, 
  subq_0.c7 as c7, 
  case when (subq_0.c2 &
-- 308005492
 (select xxxxxxxx from students3)
          ) 
      and ((select xxxxxxxx from students3)
           ||
-- 1211802274
 MOD
-- 652639833
(
          (select ttt from students3)
            ,
          null)) then subq_0.c2 else subq_0.c2 end
     as c8
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        ref_0.xxxxxxxx as c1, 
        ref_3.student_id2 as c2, 
        ref_6.xxxxxxxx as c3, 
        ref_0.xxxxxxxx as c4, 
        ref_6.student_id4 as c5, 
        ref_4.student_id4 as c6, 
        ref_1.xxxxxxxx as c7
      from 
        students3 as ref_0
              inner join students3 as ref_1
              on ((1=1))
            left join students3 as ref_2
            on (ref_0.xxxxxxxx >=
-- 1907056588
 ref_2.ttt)
          inner join students as ref_3
              inner join students3 as ref_4
              on ((ref_4.xxxxxxxx <
-- 202744525
 ref_4.ttt) 
                  or (ref_4.student_id4 is NULL))
            right join students as ref_5
              right join students3 as ref_6
              on (ref_5.student_id2 is NULL)
            on ((ref_5.student_id2 is not NULL) 
                or (ref_4.xxxxxxxx =
-- 676952202
 ref_6.student_id4))
          on (ref_0.ttt LIKE
-- 1797704700
 ref_2.xxxxxxxx)
      where ref_5.student_id3 AND
-- 1495286920
 JSON_LENGTH
-- 116094208
(
          ref_5.student_id3)) as subq_0
where subq_0.c6 >
-- 581221244
 VALUES
-- 329888963
(
    subq_0.c7)