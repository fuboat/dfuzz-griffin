select  
  subq_0.c2 as c0, 
  subq_0.c8 as c1, 
  subq_0.c9 as c2, 
  subq_0.c5 as c3
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        ref_1.xxxxxxxx as c1, 
        ref_1.xxxxxxxx as c2, 
        case when EXISTS (
            select  
                ref_1.xxxxxxxx as c0, 
                ref_2.xxxxxxxx as c1, 
                ref_2.student_id4 as c2
              from 
                students3 as ref_4
              where ref_3.student_id4 ||
-- 1617876982
 null) then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
           as c3, 
        ref_0.student_id4 as c4, 
        ref_0.ttt as c5, 
        ref_2.ttt as c6, 
        ref_0.xxxxxxxx as c7, 
        ref_1.ttt as c8, 
        (select student_id from students)
           as c9
      from 
        students3 as ref_0
              inner join students3 as ref_1
              on (ref_0.ttt = ref_1.ttt )
            left join students3 as ref_2
            on (ref_2.xxxxxxxx <>
-- 1876855542
 ref_1.ttt)
          inner join students3 as ref_3
          on (ref_1.ttt = ref_3.ttt )
      where ref_2.xxxxxxxx is NULL) as subq_0
where case when (VALUES
-- 425380177
(
          subq_0.c0) >
-- 1566288819
 subq_0.c4) 
      and (subq_0.c6 &&
-- 402724286
 subq_0.c7) then subq_0.c4 else subq_0.c4 end
     AND
-- 661761152
 subq_0.c6