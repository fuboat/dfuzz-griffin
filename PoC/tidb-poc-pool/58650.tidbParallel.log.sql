select  
  case when subq_0.c0 XOR
-- 1765800805
 subq_0.c2 then PERIOD_DIFF
-- 994996828
(
      coalesce(case when (select ttt from students3)
               LIKE
-- 682048425
 subq_0.c2 then null else null end
          ,
        nullif(nullif(null,
            (select ttt from students3)
              ),
          case when subq_0.c2 <>
-- 2141416429
 subq_0.c2 then (select ttt from students3)
               else (select ttt from students3)
               end
            )),
      CONCAT_WS
-- 437765757
(
        case when subq_0.c1 is NULL then case when ((subq_0.c0 AND
-- 724241990
 subq_0.c1) 
                or ((select ttt from students3)
                     ^
-- 1203465657
 subq_0.c0)) 
              and (null AND
-- 418775270
 (select ttt from students3)
                  ) then null else null end
             else case when ((subq_0.c0 AND
-- 724241990
 subq_0.c1) 
                or ((select ttt from students3)
                     ^
-- 1203465657
 subq_0.c0)) 
              and (null AND
-- 418775270
 (select ttt from students3)
                  ) then null else null end
             end
          ,
        null)) else PERIOD_DIFF
-- 994996828
(
      coalesce(case when (select ttt from students3)
               LIKE
-- 682048425
 subq_0.c2 then null else null end
          ,
        nullif(nullif(null,
            (select ttt from students3)
              ),
          case when subq_0.c2 <>
-- 2141416429
 subq_0.c2 then (select ttt from students3)
               else (select ttt from students3)
               end
            )),
      CONCAT_WS
-- 437765757
(
        case when subq_0.c1 is NULL then case when ((subq_0.c0 AND
-- 724241990
 subq_0.c1) 
                or ((select ttt from students3)
                     ^
-- 1203465657
 subq_0.c0)) 
              and (null AND
-- 418775270
 (select ttt from students3)
                  ) then null else null end
             else case when ((subq_0.c0 AND
-- 724241990
 subq_0.c1) 
                or ((select ttt from students3)
                     ^
-- 1203465657
 subq_0.c0)) 
              and (null AND
-- 418775270
 (select ttt from students3)
                  ) then null else null end
             end
          ,
        null)) end
     as c0
from 
  (select  
        ref_6.student_id3 as c0, 
        case when (ref_6.student_id is NULL) 
            and (ref_2.student_id XOR
-- 1765800805
 ref_5.xxxxxxxx) then LTRIM
-- 1130961353
(
            ref_1.xxxxxxxx) else LTRIM
-- 1130961353
(
            ref_1.xxxxxxxx) end
           as c1, 
        ref_1.xxxxxxxx as c2
      from 
        students as ref_0
          inner join students3 as ref_1
              right join students as ref_2
                  inner join students3 as ref_3
                  on ((1<>1))
                right join students as ref_4
                on ((((ref_3.xxxxxxxx OR
-- 142611409
 ref_3.ttt) 
                        and (ref_3.xxxxxxxx &
-- 1703387973
 ref_3.ttt)) 
                      and (null !=
-- 1029412418
 ref_3.ttt)) 
                    and (((ref_4.student_id3 ||
-- 1005555898
 ref_3.ttt) 
                        and (22 is not NULL)) 
                      and (ref_2.student_id3 is not NULL)))
              on (ref_1.student_id4 = ref_2.student_id )
            right join students3 as ref_5
              left join students as ref_6
              on (ref_5.xxxxxxxx &&
-- 2112528260
 ref_5.xxxxxxxx)
            on ((1<>1))
          on (ref_0.student_id2 XOR
-- 1305369615
 ref_6.student_id2)
      where ref_6.student_id3 XOR
-- 1765800805
 ref_3.xxxxxxxx) as subq_0
where subq_0.c1 <>
-- 2067598095
 VALUES
-- 408906622
(
    subq_0.c0)