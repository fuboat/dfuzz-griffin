select  
  subq_1.c2 as c0, 
  subq_0.c0 as c1
from 
  (select  
          ref_1.student_id4 as c0
        from 
          students as ref_0
            left join students3 as ref_1
            on (((1<>1)) 
                or ((1<>1)))
        where (1=1)) as subq_0
    inner join (select  
          ref_3.student_id4 as c0, 
          ref_3.xxxxxxxx as c1, 
          (select student_id2 from students)
             as c2, 
          ref_3.ttt as c3, 
          coalesce(ref_3.xxxxxxxx,
            null) as c4, 
          ref_2.ttt as c5, 
          ref_3.xxxxxxxx as c6, 
          ref_3.ttt as c7
        from 
          students3 as ref_2
            left join students3 as ref_3
            on (ref_3.xxxxxxxx &&
-- 1089224572
 ref_3.ttt)
        where ref_2.student_id4 <
-- 273065737
 ref_2.xxxxxxxx) as subq_1
    on (subq_1.c4 >=
-- 1120513318
 subq_1.c6)
where (select xxxxxxxx from students3)
     <
-- 1874874068
 case when VALUES
-- 821004759
(
        subq_1.c6) =
-- 1388658504
 subq_1.c3 then subq_1.c2 else subq_1.c2 end
    