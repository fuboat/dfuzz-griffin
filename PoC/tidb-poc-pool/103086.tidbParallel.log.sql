select  
  case when JSON_ARRAY
-- 1134363460
(
        (select xxxxxxxx from students3)
          ,
        null) |
-- 1941243762
 GREATEST
-- 1265175635
(
        subq_0.c0,
        null) then asin
-- 236698281
(
      case when ((select ttt from students3)
               <
-- 1313365118
 (select xxxxxxxx from students3)
              ) 
          and ((select xxxxxxxx from students3)
               ^
-- 1150387176
 null) then nullif(null,
          case when subq_0.c0 ||
-- 1737891187
 subq_0.c0 then (select ttt from students3)
               else (select ttt from students3)
               end
            ) else nullif(null,
          case when subq_0.c0 ||
-- 1737891187
 subq_0.c0 then (select ttt from students3)
               else (select ttt from students3)
               end
            ) end
        ) else asin
-- 236698281
(
      case when ((select ttt from students3)
               <
-- 1313365118
 (select xxxxxxxx from students3)
              ) 
          and ((select xxxxxxxx from students3)
               ^
-- 1150387176
 null) then nullif(null,
          case when subq_0.c0 ||
-- 1737891187
 subq_0.c0 then (select ttt from students3)
               else (select ttt from students3)
               end
            ) else nullif(null,
          case when subq_0.c0 ||
-- 1737891187
 subq_0.c0 then (select ttt from students3)
               else (select ttt from students3)
               end
            ) end
        ) end
     as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  (select student_id2 from students)
     as c8, 
  subq_0.c0 as c9, 
  subq_0.c0 as c10, 
  subq_0.c0 as c11, 
  92 as c12
from 
  (select  
        69 as c0
      from 
        students3 as ref_0
              inner join students3 as ref_1
                right join students as ref_2
                on (ref_1.student_id4 = ref_2.student_id )
              on ((1=1))
            right join students as ref_3
            on ((ref_1.ttt >=
-- 127011757
 ref_3.student_id2) 
                and (ref_0.student_id4 >=
-- 537928300
 ref_0.ttt))
          left join students as ref_4
          on (ref_2.student_id2 ||
-- 69929843
 ref_0.ttt)
      where null %
-- 3193828
 ref_0.xxxxxxxx) as subq_0
where coalesce(coalesce((select ttt from students3)
        ,
      (select ttt from students3)
        ),
    case when subq_0.c0 <>
-- 2014020105
 subq_0.c0 then power
-- 374052336
(
        coalesce((select ttt from students3)
            ,
          nullif(null,
            (select ttt from students3)
              )),
        subq_0.c0) else power
-- 374052336
(
        coalesce((select ttt from students3)
            ,
          nullif(null,
            (select ttt from students3)
              )),
        subq_0.c0) end
      ) LIKE
-- 740165329
 case when (coalesce(case when (select xxxxxxxx from students3)
                 >=
-- 639464588
 subq_0.c0 then (select ttt from students3)
               else (select ttt from students3)
               end
            ,
          (select ttt from students3)
            ) <>
-- 772717349
 null) 
      or (CONCAT
-- 865500374
(
          subq_0.c0) XOR
-- 1434471058
 coalesce((select ttt from students3)
            ,
          null)) then VALUES
-- 1479549128
(
      subq_0.c0) else VALUES
-- 1479549128
(
      subq_0.c0) end
    