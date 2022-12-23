select  
  subq_1.c1 as c0, 
  POWER
-- 2120048699
(
    subq_1.c2,
    null) as c1, 
  subq_1.c1 as c2, 
  subq_1.c2 as c3, 
  subq_1.c2 as c4, 
  case when (null <=
-- 647336451
 subq_1.c1) 
      or (((((subq_1.c1 XOR
-- 1040480202
 subq_1.c1) 
              and ((subq_1.c2 is not NULL) 
                or ((subq_1.c1 %
-- 1908636548
 (select student_id from students)
                      ) 
                  and (subq_1.c0 /
-- 700859594
 subq_1.c0)))) 
            and (subq_1.c0 XOR
-- 1628048919
 (select xxxxxxxx from students3)
                )) 
          and ((null &&
-- 2120757938
 null) 
            or (subq_1.c1 &
-- 1217568547
 subq_1.c0))) 
        and (subq_1.c2 *
-- 973331705
 subq_1.c2)) then subq_1.c1 else subq_1.c1 end
     as c5, 
  34 as c6
from 
  (select  
        nullif(subq_0.c6,
          subq_0.c6) as c0, 
        subq_0.c7 as c1, 
        subq_0.c1 as c2, 
        subq_0.c8 as c3
      from 
        (select  
              ref_1.student_id as c0, 
              ref_1.student_id3 as c1, 
              ref_1.student_id3 as c2, 
              31 as c3, 
              ref_0.ttt as c4, 
              ref_1.student_id as c5, 
              ref_0.ttt as c6, 
              ref_0.student_id4 as c7, 
              ref_1.student_id3 as c8
            from 
              students3 as ref_0
                right join students as ref_1
                on ((ref_1.student_id2 AND
-- 2012444768
 ref_0.xxxxxxxx) 
                    and ((ref_1.student_id3 OR
-- 1413198849
 ref_0.student_id4) 
                      or (ref_1.student_id3 <>
-- 290872056
 ref_1.student_id3)))
            where ref_1.student_id2 OR
-- 75993010
 ref_0.ttt) as subq_0
      where EXISTS (
        select  
            ref_2.student_id3 as c0
          from 
            students as ref_2
              right join students3 as ref_3
              on (ref_2.student_id2 = ref_3.student_id4 )
          where subq_0.c6 !=
-- 962672025
 ref_3.xxxxxxxx)) as subq_1
where null !=
-- 331053297
 nullif(TIME_FORMAT
-- 1533344553
(
      subq_1.c1,
      (select ttt from students3)
        ),
    case when null >
-- 127011757
 subq_1.c2 then VALUES
-- 1479549128
(
        subq_1.c0) else VALUES
-- 1479549128
(
        subq_1.c0) end
      )