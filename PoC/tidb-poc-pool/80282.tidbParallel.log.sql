select  
  coalesce(case when subq_0.c1 !=
-- 1804289383
 subq_0.c1 then coalesce((select student_id2 from students)
          ,
        subq_0.c0) else coalesce((select student_id2 from students)
          ,
        subq_0.c0) end
      ,
    subq_0.c0) as c0, 
  case when subq_0.c1 is not NULL then subq_0.c0 else subq_0.c0 end
     as c1, 
  (select student_id4 from students3)
     as c2, 
  subq_0.c0 as c3, 
  subq_0.c1 as c4, 
  subq_0.c0 as c5, 
  subq_0.c1 as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8, 
  subq_0.c0 as c9, 
  subq_0.c1 as c10, 
  38 as c11, 
  subq_0.c1 as c12
from 
  (select  
        VALUES
-- 22557051
(
          ref_3.xxxxxxxx) as c0, 
        ref_3.ttt as c1
      from 
        students3 as ref_0
              left join students3 as ref_1
              on ((select xxxxxxxx from students3)
                     MOD
-- 1874799051
 ref_1.xxxxxxxx)
            left join students3 as ref_2
                left join students3 as ref_3
                on ((ref_2.xxxxxxxx is NULL) 
                    and (ref_3.student_id4 =
-- 780821396
 (select xxxxxxxx from students3)
                        ))
              left join students3 as ref_4
                left join students as ref_5
                on (ref_4.ttt &&
-- 1330573317
 ref_4.ttt)
              on ((1=1))
            on (ref_0.ttt OR
-- 1281830857
 ref_0.ttt)
          inner join students as ref_6
          on (ref_2.ttt is not NULL)
      where (ref_2.ttt &&
-- 1330573317
 ref_2.ttt) 
        or (ref_3.ttt is NULL)) as subq_0
where subq_0.c1 &
-- 1477171087
 ADDDATE
-- 1814887560
(
    subq_0.c1,
    subq_0.c0)