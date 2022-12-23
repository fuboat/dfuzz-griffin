select  
  case when subq_0.c1 |
-- 1518749253
 subq_0.c1 then subq_0.c0 else subq_0.c0 end
     as c0, 
  case when (select xxxxxxxx from students3)
         is not NULL then subq_0.c0 else subq_0.c0 end
     as c1, 
  subq_0.c0 as c2, 
  YEARWEEK
-- 1311572935
(
    case when EXISTS (
        select  
            (select student_id4 from students3)
               as c0, 
            ref_5.student_id as c1, 
            subq_0.c1 as c2, 
            subq_0.c0 as c3
          from 
            students as ref_5
              inner join students as ref_6
              on ((((1<>1)) 
                    or ((ref_5.student_id3 <
-- 1016536753
 null) 
                      and ((ref_6.student_id2 OR
-- 322232273
 ref_6.student_id) 
                        or ((((1=1)) 
                            or (subq_0.c0 <=
-- 1411681975
 null)) 
                          and ((1=1)))))) 
                  and ((1=1)))
          where (null /
-- 1148830593
 ref_6.student_id) 
            or (subq_0.c0 LIKE
-- 985119375
 null)) then (select student_id4 from students3)
         else (select student_id4 from students3)
         end
      ,
    coalesce(nullif(null,
        coalesce((select ttt from students3)
            ,
          case when subq_0.c1 %
-- 1894568290
 subq_0.c0 then (select ttt from students3)
               else (select ttt from students3)
               end
            )),
      nullif(case when (1=1) then (select ttt from students3)
             else (select ttt from students3)
             end
          ,
        case when ((select ttt from students3)
                 MOD
-- 990608995
 subq_0.c0) 
            or (EXISTS (
              select  
                  ref_7.student_id as c0, 
                  subq_0.c1 as c1, 
                  subq_0.c0 as c2, 
                  ref_7.student_id2 as c3
                from 
                  students as ref_7
                where subq_0.c0 >
-- 1882322541
 ref_7.student_id3)) then null else null end
          ))) as c3, 
  subq_0.c1 as c4, 
  subq_0.c0 as c5
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        ref_4.student_id2 as c1
      from 
        students3 as ref_0
              left join students3 as ref_1
              on ((select xxxxxxxx from students3)
                     <
-- 1117830110
 ref_0.xxxxxxxx)
            right join students3 as ref_2
            on ((1<>1))
          right join students3 as ref_3
            right join students as ref_4
            on (ref_4.student_id2 is not NULL)
          on ((ref_0.ttt *
-- 674087531
 ref_1.ttt) 
              or (ref_2.ttt ^
-- 2142068427
 ref_1.xxxxxxxx))
      where case when ref_0.ttt =
-- 1827462271
 ref_2.xxxxxxxx then (select student_id from students)
             else (select student_id from students)
             end
           LIKE
-- 1226064959
 case when (1<>1) then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
          ) as subq_0
where case when subq_0.c0 OR
-- 1460097567
 subq_0.c0 then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     <
-- 1491567528
 VALUES
-- 1275803427
(
    subq_0.c0)