select  
  subq_1.c14 as c0
from 
  (select  
        VALUES
-- 1220637267
(
          ref_3.student_id2) as c0, 
        subq_0.c0 as c1, 
        ref_3.student_id2 as c2, 
        subq_0.c0 as c3, 
        subq_0.c0 as c4, 
        JSON_MERGE_PATCH
-- 1560063084
(
          ref_2.ttt,
          ref_2.ttt) as c5, 
        ref_2.xxxxxxxx as c6, 
        subq_0.c0 as c7, 
        ref_2.student_id4 as c8, 
        (select student_id3 from students)
           as c9, 
        ref_3.student_id as c10, 
        subq_0.c0 as c11, 
        nullif(ref_2.ttt,
          ref_2.ttt) as c12, 
        subq_0.c0 as c13, 
        subq_0.c0 as c14, 
        ref_2.xxxxxxxx as c15, 
        ref_3.student_id3 as c16
      from 
        (select  
                ref_0.student_id3 as c0
              from 
                students as ref_0
                  left join students as ref_1
                  on (ref_0.student_id3 = ref_1.student_id )
              where null <
-- 545320585
 ref_0.student_id3) as subq_0
          right join students3 as ref_2
            left join students as ref_3
            on (((1<>1)) 
                or ((ref_2.ttt is NULL) 
                  or ((1=1))))
          on (ref_2.ttt <=
-- 423873964
 ref_2.ttt)
      where ref_3.student_id2 <
-- 1230886687
 ref_2.student_id4) as subq_1
where ((subq_1.c6 /
-- 1362407396
 subq_1.c12) 
    and ((subq_1.c6 <=
-- 156275812
 subq_1.c3) 
      or (((subq_1.c16 !=
-- 1767261420
 subq_1.c5) 
          and (subq_1.c12 ^
-- 1003518947
 subq_1.c2)) 
        or ((subq_1.c0 *
-- 1952822940
 subq_1.c6) 
          and (((subq_1.c5 %
-- 1133126168
 subq_1.c2) 
              and (subq_1.c4 =
-- 393352512
 subq_1.c13)) 
            and ((subq_1.c5 <
-- 958942307
 subq_1.c4) 
              and (subq_1.c12 >=
-- 174542394
 subq_1.c12))))))) 
  and ((subq_1.c6 <>
-- 1406067367
 subq_1.c12) 
    and ((case when subq_1.c8 <=
-- 2141416429
 subq_1.c10 then subq_1.c9 else subq_1.c9 end
           >=
-- 2134028943
 subq_1.c14) 
      and (subq_1.c5 >
-- 1083651148
 (select ttt from students3)
          )))