select  
  case when (select student_id4 from students3)
         MOD
-- 2016764524
 coalesce(null,
        case when null OR
-- 1281830857
 null then (select ttt from students3)
             else (select ttt from students3)
             end
          ) then subq_0.c0 else subq_0.c0 end
     as c0
from 
  (select  
        ref_2.student_id2 as c0, 
        ref_4.student_id4 as c1
      from 
        students as ref_0
          left join students as ref_1
                inner join students as ref_2
                on (ref_2.student_id !=
-- 783368690
 null)
              inner join students3 as ref_3
              on (ref_3.ttt >
-- 1197352298
 ref_3.ttt)
            inner join students3 as ref_4
            on (ref_3.ttt |
-- 2032894977
 ref_4.ttt)
          on (ref_3.ttt %
-- 608413784
 (select xxxxxxxx from students3)
                )
      where VALUES
-- 1315147408
(
          ref_4.xxxxxxxx) %
-- 572660336
 ref_2.student_id2) as subq_0
where POWER
-- 2146220943
(
    case when ((select xxxxxxxx from students3)
             /
-- 1909002904
 subq_0.c1) 
        and (((select student_id4 from students3)
               >=
-- 150517567
 null) 
          and ((1<>1))) then case when (subq_0.c1 OR
-- 530498338
 (select xxxxxxxx from students3)
              ) 
          and (((subq_0.c1 is NULL) 
              or (subq_0.c0 <>
-- 638422090
 null)) 
            or ((select ttt from students3)
                 =
-- 1070575321
 (select ttt from students3)
                )) then null else null end
         else case when (subq_0.c1 OR
-- 530498338
 (select xxxxxxxx from students3)
              ) 
          and (((subq_0.c1 is NULL) 
              or (subq_0.c0 <>
-- 638422090
 null)) 
            or ((select ttt from students3)
                 =
-- 1070575321
 (select ttt from students3)
                )) then null else null end
         end
      ,
    subq_0.c1) <=
-- 1977648522
 (select xxxxxxxx from students3)
    