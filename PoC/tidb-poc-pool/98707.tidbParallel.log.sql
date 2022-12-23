select  
  PERIOD_DIFF
-- 632998733
(
    subq_0.c2,
    YEARWEEK
-- 869561491
(
      subq_0.c0,
      (select ttt from students3)
        )) as c0, 
  subq_0.c1 as c1, 
  JSON_MERGE_PATCH
-- 671125200
(
    (select student_id from students)
      ,
    subq_0.c2) as c2, 
  subq_0.c2 as c3, 
  subq_0.c0 as c4, 
  case when coalesce((select xxxxxxxx from students3)
          ,
        nullif((select xxxxxxxx from students3)
            ,
          null)) /
-- 2102119446
 subq_0.c0 then subq_0.c1 else subq_0.c1 end
     as c5
from 
  (select  
        ref_2.student_id4 as c0, 
        ref_0.student_id4 as c1, 
        ref_6.ttt as c2
      from 
        students3 as ref_0
                inner join students3 as ref_1
                  inner join students3 as ref_2
                  on (ref_2.xxxxxxxx <=
-- 1837592201
 ref_2.student_id4)
                on (ref_0.student_id4 &&
-- 297569780
 ref_2.ttt)
              right join students as ref_3
                inner join students as ref_4
                on ((1=1))
              on (ref_2.student_id4 = ref_4.student_id )
            left join students3 as ref_5
            on (ref_2.ttt &&
-- 864658196
 ref_5.ttt)
          right join students3 as ref_6
          on (ref_0.student_id4 = ref_6.student_id4 )
      where (VALUES
-- 334533029
(
            ref_6.ttt) |
-- 169377985
 ref_1.xxxxxxxx) 
        or (null ||
-- 1473577823
 ref_3.student_id)) as subq_0
where log
-- 829190600
(
    (select xxxxxxxx from students3)
      ,
    subq_0.c2) <>
-- 1793957324
 subq_0.c0