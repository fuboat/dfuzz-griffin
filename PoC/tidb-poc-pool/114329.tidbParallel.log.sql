select  
  (select student_id from students)
     as c0, 
  subq_0.c1 as c1, 
  subq_0.c2 as c2, 
  subq_0.c3 as c3, 
  subq_0.c2 as c4, 
  40 as c5, 
  subq_0.c0 as c6, 
  subq_0.c2 as c7, 
  (select ttt from students3)
     as c8, 
  case when subq_0.c2 ^
-- 2038661606
 subq_0.c4 then subq_0.c1 else subq_0.c1 end
     as c9
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_0.student_id3 as c1, 
        ref_0.student_id2 as c2, 
        ref_1.xxxxxxxx as c3, 
        ref_1.xxxxxxxx as c4
      from 
        students as ref_0
          left join students3 as ref_1
          on (ref_1.ttt ||
-- 1144177501
 ref_1.xxxxxxxx)
      where case when ref_1.xxxxxxxx ||
-- 579159539
 ref_1.ttt then ref_1.student_id4 else ref_1.student_id4 end
           is not NULL) as subq_0
where case when subq_0.c2 /
-- 1980263431
 case when ((1<>1)) 
          or ((select ttt from students3)
               =
-- 2014020105
 subq_0.c1) then (select ttt from students3)
           else (select ttt from students3)
           end
         then subq_0.c3 else subq_0.c3 end
     >
-- 621795933
 case when ((select xxxxxxxx from students3)
           !=
-- 865543722
 case when subq_0.c3 |
-- 1045280395
 subq_0.c1 then (select ttt from students3)
             else (select ttt from students3)
             end
          ) 
      or ((subq_0.c4 AND
-- 1024583019
 (select xxxxxxxx from students3)
            ) 
        or (subq_0.c2 %
-- 2110518776
 subq_0.c4)) then SUBTIME
-- 1949379408
(
      case when 81 OR
-- 765030798
 VALUES
-- 2117527977
(
            subq_0.c1) then case when ((subq_0.c1 %
-- 2110518776
 subq_0.c4) 
              and ((1=1))) 
            and (subq_0.c3 OR
-- 1545073913
 null) then case when subq_0.c3 %
-- 141399827
 subq_0.c0 then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when subq_0.c3 %
-- 141399827
 subq_0.c0 then (select ttt from students3)
               else (select ttt from students3)
               end
             end
           else case when ((subq_0.c1 %
-- 2110518776
 subq_0.c4) 
              and ((1=1))) 
            and (subq_0.c3 OR
-- 1545073913
 null) then case when subq_0.c3 %
-- 141399827
 subq_0.c0 then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when subq_0.c3 %
-- 141399827
 subq_0.c0 then (select ttt from students3)
               else (select ttt from students3)
               end
             end
           end
        ,
      subq_0.c4) else SUBTIME
-- 1949379408
(
      case when 81 OR
-- 765030798
 VALUES
-- 2117527977
(
            subq_0.c1) then case when ((subq_0.c1 %
-- 2110518776
 subq_0.c4) 
              and ((1=1))) 
            and (subq_0.c3 OR
-- 1545073913
 null) then case when subq_0.c3 %
-- 141399827
 subq_0.c0 then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when subq_0.c3 %
-- 141399827
 subq_0.c0 then (select ttt from students3)
               else (select ttt from students3)
               end
             end
           else case when ((subq_0.c1 %
-- 2110518776
 subq_0.c4) 
              and ((1=1))) 
            and (subq_0.c3 OR
-- 1545073913
 null) then case when subq_0.c3 %
-- 141399827
 subq_0.c0 then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when subq_0.c3 %
-- 141399827
 subq_0.c0 then (select ttt from students3)
               else (select ttt from students3)
               end
             end
           end
        ,
      subq_0.c4) end
    