select  
  subq_0.c2 as c0, 
  subq_0.c4 as c1, 
  subq_0.c1 as c2, 
  subq_0.c5 as c3, 
  subq_0.c0 as c4, 
  subq_0.c5 as c5, 
  subq_0.c1 as c6, 
  subq_0.c0 as c7, 
  json_object
-- 1787643316
(
    case when ((subq_0.c2 !=
-- 1303455736
 subq_0.c1) 
          and ((select ttt from students3)
               >
-- 446340713
 subq_0.c1)) 
        and ((1=1)) then case when subq_0.c3 &
-- 1889947178
 null then subq_0.c4 else subq_0.c4 end
         else case when subq_0.c3 &
-- 1889947178
 null then subq_0.c4 else subq_0.c4 end
         end
      ,
    subq_0.c0) as c8
from 
  (select  
        ref_3.xxxxxxxx as c0, 
        ref_0.xxxxxxxx as c1, 
        JSON_MERGE_PATCH
-- 902411556
(
          coalesce(ref_3.student_id4,
            ref_2.student_id2),
          ref_2.student_id3) as c2, 
        ref_5.student_id as c3, 
        ref_1.student_id4 as c4, 
        ref_5.student_id3 as c5
      from 
        students3 as ref_0
            right join students3 as ref_1
              left join students as ref_2
              on (ref_1.xxxxxxxx MOD
-- 2009726312
 ref_1.xxxxxxxx)
            on (ref_1.ttt &&
-- 402724286
 ref_0.xxxxxxxx)
          right join students3 as ref_3
              right join students3 as ref_4
              on (ref_3.student_id4 <>
-- 1472713773
 ref_3.ttt)
            right join students as ref_5
            on (ref_4.ttt AND
-- 552910253
 ref_3.xxxxxxxx)
          on (ref_0.ttt MOD
-- 672655340
 (select student_id4 from students3)
                )
      where ref_1.ttt >=
-- 648031326
 ref_5.student_id3) as subq_0
where ((subq_0.c2 &&
-- 1469834481
 subq_0.c1) 
    and (((subq_0.c3 =
-- 719346228
 subq_0.c1) 
        and (subq_0.c0 ^
-- 19485054
 subq_0.c0)) 
      and ((EXISTS (
          select  
              subq_0.c0 as c0, 
              69 as c1, 
              ref_6.student_id3 as c2, 
              subq_0.c3 as c3, 
              ref_6.student_id2 as c4, 
              subq_0.c4 as c5, 
              subq_0.c0 as c6
            from 
              students as ref_6
            where (1=1))) 
        and (subq_0.c5 XOR
-- 1282648518
 (select ttt from students3)
            )))) 
  or ((mod
-- 646252101
(
        subq_0.c1,
        nullif((select ttt from students3)
            ,
          (select ttt from students3)
            )) ||
-- 703550253
 VALUES
-- 1028676782
(
        subq_0.c1)) 
    and (subq_0.c1 <
-- 1034949299
 nullif(subq_0.c0,
        subq_0.c0)))