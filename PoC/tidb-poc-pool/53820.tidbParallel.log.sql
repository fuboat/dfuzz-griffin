select  
  subq_0.c1 as c0, 
  61 as c1, 
  coalesce(subq_0.c6,
    subq_0.c1) as c2, 
  subq_0.c7 as c3, 
  subq_0.c5 as c4, 
  CHARSET
-- 570904491
(
    coalesce(case when subq_0.c10 >=
-- 356359602
 (select xxxxxxxx from students3)
             then subq_0.c9 else subq_0.c9 end
        ,
      subq_0.c6)) as c5, 
  subq_0.c7 as c6, 
  case when subq_0.c7 %
-- 1052646493
 subq_0.c10 then subq_0.c6 else subq_0.c6 end
     as c7
from 
  (select  
        case when EXISTS (
            select  
                ref_3.student_id4 as c0, 
                ref_2.student_id2 as c1
              from 
                students3 as ref_3
                  inner join students as ref_4
                  on (ref_0.ttt >=
-- 996947684
 ref_3.ttt)
              where null XOR
-- 1426647847
 ref_2.student_id3) then ref_1.student_id4 else ref_1.student_id4 end
           as c0, 
        ref_2.student_id2 as c1, 
        ref_0.student_id4 as c2, 
        ref_2.student_id as c3, 
        ref_1.student_id4 as c4, 
        ref_0.xxxxxxxx as c5, 
        ref_0.student_id4 as c6, 
        ref_1.ttt as c7, 
        ref_0.student_id4 as c8, 
        ref_2.student_id as c9, 
        ref_0.ttt as c10
      from 
        students3 as ref_0
            right join students3 as ref_1
            on (ref_1.student_id4 <
-- 2026816104
 ref_1.xxxxxxxx)
          left join students as ref_2
          on (ref_2.student_id3 is NULL)
      where (select ttt from students3)
           !=
-- 417023023
 ref_0.xxxxxxxx) as subq_0
where right
-- 627293232
(
    coalesce(subq_0.c1,
      (select student_id4 from students3)
        ),
    subq_0.c3) >
-- 1429696174
 VALUES
-- 1931876599
(
    subq_0.c1)