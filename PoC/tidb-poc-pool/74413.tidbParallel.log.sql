select  
  subq_0.c1 as c0, 
  24 as c1
from 
  (select  
            ref_0.ttt as c0, 
            ref_0.xxxxxxxx as c1
          from 
            students3 as ref_0
          where ref_0.student_id4 <>
-- 2141416429
 ref_0.student_id4) as subq_0
      inner join students3 as ref_1
        right join (select  
              ref_2.xxxxxxxx as c0, 
              ref_2.ttt as c1, 
              ref_2.xxxxxxxx as c2
            from 
              students3 as ref_2
            where ((ref_2.xxxxxxxx ||
-- 574027320
 ref_2.xxxxxxxx) 
                and (ref_2.xxxxxxxx is not NULL)) 
              and (ref_2.student_id4 <
-- 690111448
 ref_2.ttt)) as subq_1
        on ((ref_1.ttt AND
-- 1697538877
 ref_1.student_id4) 
            or (subq_1.c1 OR
-- 1146162141
 subq_1.c2))
      on (subq_0.c1 XOR
-- 433142383
 VALUES
-- 1827506915
(
            subq_1.c0))
    inner join students as ref_3
    on ((49 <=
-- 240263333
 (select xxxxxxxx from students3)
            ) 
        or (ref_1.ttt =
-- 1502023415
 subq_1.c0))
where (EXISTS (
    select  
        ref_3.student_id3 as c0, 
        subq_1.c2 as c1
      from 
        students as ref_4
            inner join students3 as ref_5
              right join students as ref_6
              on (ref_1.ttt /
-- 1408492692
 ref_3.student_id2)
            on (subq_1.c0 &&
-- 1469669516
 subq_0.c0)
          left join students3 as ref_7
            left join students3 as ref_8
            on (subq_0.c0 &&
-- 56054364
 ref_1.ttt)
          on (ref_5.ttt !=
-- 1221098605
 subq_1.c0)
      where ref_7.xxxxxxxx &
-- 1615167308
 ref_5.xxxxxxxx)) 
  or (((select student_id from students)
         &
-- 81243750
 coalesce(subq_0.c0,
        ref_1.ttt)) 
    and ((((ref_3.student_id2 =
-- 1944644439
 subq_1.c0) 
          and (ref_1.student_id4 >=
-- 953483303
 subq_1.c0)) 
        and (((1<>1)) 
          and ((subq_0.c0 OR
-- 1146162141
 (select xxxxxxxx from students3)
                ) 
            or (subq_1.c1 ^
-- 2055825325
 (select xxxxxxxx from students3)
                )))) 
      and ((ref_3.student_id3 =
-- 1221216242
 subq_0.c0) 
        or (subq_1.c0 ^
-- 511574682
 subq_0.c0))))