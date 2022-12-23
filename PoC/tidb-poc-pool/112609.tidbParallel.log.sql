select  
  subq_0.c4 as c0, 
  subq_0.c5 as c1
from 
  (select  
        ref_5.ttt as c0, 
        ref_0.student_id2 as c1, 
        ref_1.student_id3 as c2, 
        ref_3.ttt as c3, 
        ref_0.student_id2 as c4, 
        ref_5.ttt as c5
      from 
        students as ref_0
            left join students as ref_1
              inner join students3 as ref_2
                left join students3 as ref_3
                on ((1=1))
              on (ref_2.xxxxxxxx &
-- 512596234
 ref_3.ttt)
            on (ref_3.xxxxxxxx %
-- 1103162496
 ref_2.ttt)
          left join students as ref_4
            inner join students3 as ref_5
              inner join students3 as ref_6
                right join students3 as ref_7
                on (ref_7.student_id4 <
-- 815611343
 ref_7.ttt)
              on (ref_6.xxxxxxxx !=
-- 522665740
 ref_7.xxxxxxxx)
            on (ref_4.student_id3 %
-- 1395668112
 ref_5.ttt)
          on (ref_2.ttt /
-- 770477853
 ref_6.ttt)
      where EXISTS (
        select  
            ref_9.ttt as c0, 
            ref_0.student_id as c1, 
            ref_6.student_id4 as c2, 
            ref_1.student_id as c3, 
            ref_9.xxxxxxxx as c4, 
            ref_5.xxxxxxxx as c5, 
            34 as c6, 
            ref_3.ttt as c7, 
            ref_7.ttt as c8, 
            ref_6.xxxxxxxx as c9
          from 
            students as ref_8
              right join students3 as ref_9
              on (ref_8.student_id = ref_9.student_id4 )
          where ref_9.xxxxxxxx >=
-- 156046341
 ref_6.xxxxxxxx)) as subq_0
where case when ((((select student_id4 from students3)
               ^
-- 1426647847
 subq_0.c1) 
          and (subq_0.c0 <=
-- 148218652
 null)) 
        and (73 is NULL)) 
      and (subq_0.c4 =
-- 489095609
 subq_0.c0) then VALUES
-- 1232549909
(
      subq_0.c3) else VALUES
-- 1232549909
(
      subq_0.c3) end
     ||
-- 2099898397
 subq_0.c4