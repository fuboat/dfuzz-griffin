select  
  MONTH
-- 1561006484
(
    case when ref_1.student_id3 is NULL then (select ttt from students3)
         else (select ttt from students3)
         end
      ) as c0, 
  subq_0.c1 as c1, 
  ref_1.student_id as c2
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id3 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id2 as c7, 
          ref_0.student_id2 as c8, 
          ref_0.student_id as c9
        from 
          students as ref_0
        where ref_0.student_id3 >
-- 105575579
 (select xxxxxxxx from students3)
            ) as subq_0
    left join students as ref_1
    on (JSON_ARRAY
-- 300819353
(
          (select xxxxxxxx from students3)
            ,
          (select ttt from students3)
            ) =
-- 1896306640
 case when (select ttt from students3)
               =
-- 697517721
 ref_1.student_id then null else null end
          )
where case when (select xxxxxxxx from students3)
         OR
-- 1232056856
 coalesce(coalesce(case when (1=1) then null else null end
            ,
          (select ttt from students3)
            ),
        case when (ref_1.student_id is NULL) 
            and ((1<>1)) then coalesce((select ttt from students3)
              ,
            (select ttt from students3)
              ) else coalesce((select ttt from students3)
              ,
            (select ttt from students3)
              ) end
          ) then concat
-- 1464355903
(
      nullif(ref_1.student_id2,
        75),
      VALUES
-- 38199531
(
        ref_1.student_id2)) else concat
-- 1464355903
(
      nullif(ref_1.student_id2,
        75),
      VALUES
-- 38199531
(
        ref_1.student_id2)) end
     *
-- 200747796
 (select xxxxxxxx from students3)
    