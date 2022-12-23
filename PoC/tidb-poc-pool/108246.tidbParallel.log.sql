select  
  subq_0.c5 as c0, 
  case when (subq_0.c0 <
-- 2027907669
 (select xxxxxxxx from students3)
          ) 
      or ((1=1)) then subq_0.c2 else subq_0.c2 end
     as c1, 
  subq_0.c4 as c2, 
  subq_0.c8 as c3, 
  case when ((1<>1)) 
      or (nullif(subq_0.c3,
          subq_0.c6) *
-- 1231192379
 nullif(null,
          (select xxxxxxxx from students3)
            )) then subq_0.c8 else subq_0.c8 end
     as c4, 
  subq_0.c2 as c5, 
  87 as c6, 
  subq_0.c5 as c7, 
  subq_0.c3 as c8, 
  9 as c9, 
  case when subq_0.c6 is not NULL then subq_0.c8 else subq_0.c8 end
     as c10
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_0.student_id as c1, 
        ref_1.ttt as c2, 
        ref_2.student_id as c3, 
        ref_0.student_id as c4, 
        ref_2.student_id as c5, 
        ref_2.student_id as c6, 
        ref_1.ttt as c7, 
        ref_0.student_id2 as c8
      from 
        students as ref_0
          inner join students3 as ref_1
            left join students as ref_2
            on ((1<>1))
          on ((1<>1))
      where ref_1.xxxxxxxx =
-- 711645630
 ref_1.xxxxxxxx) as subq_0
where subq_0.c1 >
-- 1927495994
 coalesce(null,
    nullif(null,
      VALUES
-- 540380270
(
        subq_0.c2)))