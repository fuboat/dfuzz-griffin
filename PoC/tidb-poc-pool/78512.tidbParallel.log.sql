select  
  subq_0.c4 as c0, 
  subq_0.c2 as c1, 
  subq_0.c5 as c2, 
  subq_0.c2 as c3, 
  AES_DECRYPT
-- 1583580085
(
    subq_0.c4,
    subq_0.c3) as c4
from 
  (select  
        ref_4.student_id2 as c0, 
        ref_7.student_id2 as c1, 
        case when (ref_0.xxxxxxxx /
-- 1894254715
 ref_5.student_id) 
            or ((ref_1.xxxxxxxx ^
-- 546774889
 ref_2.student_id3) 
              and (ref_6.ttt is not NULL)) then ref_5.student_id2 else ref_5.student_id2 end
           as c2, 
        ref_1.ttt as c3, 
        ref_0.ttt as c4, 
        ref_3.student_id2 as c5
      from 
        students3 as ref_0
            left join students3 as ref_1
              left join students as ref_2
              on (ref_1.ttt &&
-- 925728496
 ref_2.student_id)
            on (((ref_0.ttt MOD
-- 1970420178
 ref_0.xxxxxxxx) 
                  or (ref_0.ttt is not NULL)) 
                and ((ref_0.ttt *
-- 478046711
 ref_0.ttt) 
                  and ((1<>1))))
          left join students as ref_3
                inner join students as ref_4
                on ((1=1))
              inner join students as ref_5
                inner join students3 as ref_6
                on (ref_5.student_id2 = ref_6.student_id4 )
              on (((select student_id from students)
                       <=
-- 1334282987
 ref_4.student_id3) 
                  and (ref_3.student_id3 *
-- 1164820174
 ref_6.xxxxxxxx))
            inner join students as ref_7
            on (ref_4.student_id3 = ref_7.student_id )
          on (ref_3.student_id XOR
-- 1684062223
 ref_5.student_id)
      where (((ref_0.xxxxxxxx is NULL) 
            or (ref_4.student_id LIKE
-- 1873928187
 ref_6.xxxxxxxx)) 
          or (EXISTS (
            select  
                ref_3.student_id3 as c0, 
                ref_7.student_id3 as c1, 
                ref_0.ttt as c2, 
                ref_1.xxxxxxxx as c3, 
                ref_6.student_id4 as c4, 
                ref_3.student_id2 as c5, 
                ref_3.student_id2 as c6, 
                ref_4.student_id as c7, 
                (select ttt from students3)
                   as c8, 
                ref_0.student_id4 as c9, 
                ref_1.student_id4 as c10
              from 
                students3 as ref_8
              where ref_8.ttt %
-- 1474529371
 ref_8.ttt))) 
        or (VALUES
-- 1614406259
(
            ref_0.xxxxxxxx) is NULL)) as subq_0
where subq_0.c3 is NULL