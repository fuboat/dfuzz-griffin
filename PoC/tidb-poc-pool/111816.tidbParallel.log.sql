select  
  ref_4.xxxxxxxx as c0, 
  ref_8.student_id4 as c1, 
  15 as c2, 
  subq_0.c0 as c3, 
  nullif(ref_10.student_id3,
    ref_4.student_id4) as c4, 
  ref_8.xxxxxxxx as c5, 
  ref_8.ttt as c6
from 
  (select  
            ref_0.xxxxxxxx as c0, 
            ref_2.ttt as c1
          from 
            students3 as ref_0
              inner join students as ref_1
                inner join students3 as ref_2
                on (ref_1.student_id3 = ref_2.student_id4 )
              on (ref_1.student_id3 =
-- 677868206
 ref_1.student_id3)
          where ((ref_2.student_id4 =
-- 86874246
 ref_0.xxxxxxxx) 
              or ((ref_0.xxxxxxxx %
-- 1394755390
 ref_0.ttt) 
                or (ref_0.ttt ^
-- 51988646
 ref_2.xxxxxxxx))) 
            and ((1=1))) as subq_0
      inner join students as ref_3
            inner join students3 as ref_4
              inner join students3 as ref_5
              on (ref_5.ttt |
-- 649455387
 ref_5.xxxxxxxx)
            on (ref_3.student_id2 = ref_5.student_id4 )
          inner join students as ref_6
              right join students3 as ref_7
              on (((select xxxxxxxx from students3)
                       is NULL) 
                  and ((1=1)))
            inner join students3 as ref_8
              right join students as ref_9
              on (ref_8.ttt ^
-- 51988646
 ref_8.xxxxxxxx)
            on ((1=1))
          on (ref_4.student_id4 = ref_9.student_id )
        left join students as ref_10
        on ((ref_10.student_id3 >=
-- 1044017518
 ref_5.xxxxxxxx) 
            or (((ref_4.xxxxxxxx <
-- 265696686
 ref_5.ttt) 
                and (ref_8.ttt ^
-- 686769695
 ref_10.student_id2)) 
              or (((1=1)) 
                or (((ref_4.xxxxxxxx MOD
-- 1202327684
 ref_5.xxxxxxxx) 
                    or (ref_5.xxxxxxxx OR
-- 263836750
 ref_5.ttt)) 
                  and ((1=1))))))
      on ((ref_3.student_id3 is not NULL) 
          and (subq_0.c1 <
-- 476171586
 ref_5.xxxxxxxx))
    inner join students3 as ref_11
    on (ref_4.ttt XOR
-- 1888512813
 (select student_id from students)
          )
where ref_7.ttt >=
-- 1483911023
 VALUES
-- 1778174669
(
    ref_5.student_id4)