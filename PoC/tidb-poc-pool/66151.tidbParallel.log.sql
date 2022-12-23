select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1, 
  (select student_id4 from students3)
     as c2, 
  case when subq_0.c1 <
-- 1504569917
 subq_0.c1 then subq_0.c0 else subq_0.c0 end
     as c3
from 
  (select  
        ref_1.student_id2 as c0, 
        ref_2.ttt as c1
      from 
        students as ref_0
            left join students as ref_1
            on ((1=1))
          right join students3 as ref_2
          on (EXISTS (
              select  
                  ref_2.student_id4 as c0, 
                  ref_2.ttt as c1, 
                  ref_0.student_id2 as c2, 
                  ref_1.student_id as c3, 
                  ref_0.student_id2 as c4
                from 
                  students3 as ref_3
                where ref_3.ttt is NULL))
      where ref_2.xxxxxxxx &
-- 1975960378
 ref_2.xxxxxxxx) as subq_0
where (FROM_UNIXTIME
-- 95266356
(
      (select xxxxxxxx from students3)
        ,
      case when ((select student_id4 from students3)
               is NULL) 
          or ((select xxxxxxxx from students3)
               <
-- 1034949299
 subq_0.c0) then case when null &
-- 1984210012
 null then VALUES
-- 146266066
(
            subq_0.c0) else VALUES
-- 146266066
(
            subq_0.c0) end
           else case when null &
-- 1984210012
 null then VALUES
-- 146266066
(
            subq_0.c0) else VALUES
-- 146266066
(
            subq_0.c0) end
           end
        ) <=
-- 1447267605
 subq_0.c1) 
  and (NOT
-- 1242907571
(
      case when subq_0.c1 XOR
-- 478034945
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
        ) LIKE
-- 669908538
 subq_0.c1)