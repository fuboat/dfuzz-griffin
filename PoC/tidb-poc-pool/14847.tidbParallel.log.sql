select  
  subq_0.c2 as c0, 
  21 as c1
from 
  (select  
        ref_3.student_id4 as c0, 
        ref_1.ttt as c1, 
        ref_3.student_id4 as c2, 
        ref_2.student_id2 as c3
      from 
        students3 as ref_0
            right join students3 as ref_1
              left join students as ref_2
                inner join students3 as ref_3
                on (ref_2.student_id3 ||
-- 1111905179
 ref_2.student_id3)
              on (ref_1.ttt ||
-- 857576660
 ref_1.ttt)
            on (ref_3.ttt *
-- 1403877784
 ref_3.ttt)
          left join students3 as ref_4
          on (((ref_3.ttt %
-- 1085280757
 ref_4.xxxxxxxx) 
                and (((1<>1)) 
                  and (ref_0.ttt is NULL))) 
              or (ref_3.student_id4 *
-- 2083516567
 ref_0.ttt))
      where ((((ref_1.ttt >
-- 506094535
 ref_2.student_id2) 
              and (((1=1)) 
                and (ref_4.xxxxxxxx &
-- 2087194340
 ref_0.student_id4))) 
            or (((1=1)) 
              or ((ref_0.xxxxxxxx <>
-- 1056938541
 ref_2.student_id) 
                and ((ref_0.ttt /
-- 817255803
 ref_1.student_id4) 
                  and ((((1=1)) 
                      and (ref_4.xxxxxxxx ||
-- 252600430
 ref_0.xxxxxxxx)) 
                    or (ref_2.student_id &&
-- 937363194
 ref_0.student_id4)))))) 
          and ((null =
-- 840359045
 ref_0.student_id4) 
            or (ref_4.ttt /
-- 817255803
 ref_2.student_id3))) 
        and (ref_4.xxxxxxxx >=
-- 1604666431
 VALUES
-- 1939010228
(
            ref_0.xxxxxxxx))) as subq_0
where (subq_0.c0 is NULL) 
  and (case when null /
-- 817255803
 (select student_id from students)
           then subq_0.c2 else subq_0.c2 end
       &&
-- 1985738734
 UNCOMPRESSED_LENGTH
-- 1452127693
(
      FROM_UNIXTIME
-- 764376228
(
        subq_0.c0,
        subq_0.c1)))