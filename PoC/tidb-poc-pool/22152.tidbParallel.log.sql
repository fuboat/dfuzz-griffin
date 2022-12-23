select  
  ref_1.xxxxxxxx as c0, 
  ref_0.ttt as c1, 
  ref_1.xxxxxxxx as c2, 
  ref_0.xxxxxxxx as c3, 
  BIN_TO_UUID
-- 1550101877
(
    ref_1.xxxxxxxx,
    ref_0.xxxxxxxx) as c4
from 
  students3 as ref_0
    inner join students3 as ref_1
      left join (select  
            ref_2.student_id2 as c0, 
            ref_3.student_id as c1, 
            ref_3.student_id2 as c2
          from 
            students as ref_2
              right join students as ref_3
              on (ref_2.student_id2 = ref_3.student_id )
          where null *
-- 1373226340
 null) as subq_0
      on (((ref_1.student_id4 XOR
-- 1826620483
 ref_1.student_id4) 
            or ((1=1))) 
          and (ref_1.ttt ||
-- 409544918
 ref_1.xxxxxxxx))
    on (ref_1.student_id4 MOD
-- 1186631626
 (select xxxxxxxx from students3)
          )
where (((select ttt from students3)
         XOR
-- 1251300606
 ref_0.ttt) 
    and (((1<>1)) 
      or (ref_0.xxxxxxxx <
-- 6939507
 ref_0.ttt))) 
  or (ref_0.ttt <
-- 706043324
 VALUES
-- 335635625
(
      subq_0.c2))