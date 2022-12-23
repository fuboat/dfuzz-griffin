select  
  68 as c0, 
  subq_0.c1 as c1, 
  42 as c2, 
  subq_0.c0 as c3, 
  subq_0.c2 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c3 as c7, 
  subq_0.c0 as c8, 
  case when subq_0.c1 !=
-- 35005211
 null then (select ttt from students3)
       else (select ttt from students3)
       end
     as c9, 
  subq_0.c2 as c10, 
  (select xxxxxxxx from students3)
     as c11, 
  subq_0.c0 as c12, 
  subq_0.c1 as c13, 
  subq_0.c1 as c14
from 
  (select  
        case when (ref_5.ttt =
-- 2001229904
 ref_4.xxxxxxxx) 
            and (ref_4.xxxxxxxx <=
-- 1776808933
 ref_4.xxxxxxxx) then ref_6.student_id else ref_6.student_id end
           as c0, 
        ref_1.student_id3 as c1, 
        (select student_id2 from students)
           as c2, 
        ref_0.student_id2 as c3
      from 
        students as ref_0
            inner join students as ref_1
              left join students as ref_2
                inner join students as ref_3
                  inner join students3 as ref_4
                  on ((ref_3.student_id2 >=
-- 777210498
 ref_4.ttt) 
                      or ((1<>1)))
                on ((1<>1))
              on (ref_4.xxxxxxxx |
-- 845563291
 ref_3.student_id2)
            on (ref_0.student_id2 = ref_3.student_id )
          left join students3 as ref_5
            left join students as ref_6
            on (ref_6.student_id LIKE
-- 402903177
 ref_6.student_id2)
          on (ref_5.xxxxxxxx OR
-- 1232056856
 ref_3.student_id2)
      where EXISTS (
        select  
            ref_7.student_id2 as c0, 
            ref_6.student_id2 as c1
          from 
            students as ref_7
              right join students as ref_8
              on ((1<>1))
          where ref_5.xxxxxxxx >
-- 1017679567
 ref_3.student_id2)) as subq_0
where case when (ADDTIME
-- 595311776
(
          (select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ) LIKE
-- 1328104339
 subq_0.c3) 
      and ((1=1)) then case when ((select student_id4 from students3)
             is not NULL) 
        or (null <>
-- 2025187190
 COT
-- 1091714937
(
            subq_0.c0)) then null else null end
       else case when ((select student_id4 from students3)
             is not NULL) 
        or (null <>
-- 2025187190
 COT
-- 1091714937
(
            subq_0.c0)) then null else null end
       end
     !=
-- 1315634022
 case when ((select ttt from students3)
           &
-- 760313750
 (select xxxxxxxx from students3)
          ) 
      or (subq_0.c3 is NULL) then coalesce((select xxxxxxxx from students3)
        ,
      VALUES
-- 1261227241
(
        subq_0.c2)) else coalesce((select xxxxxxxx from students3)
        ,
      VALUES
-- 1261227241
(
        subq_0.c2)) end
    