select  
  ref_7.student_id4 as c0, 
  ref_2.student_id2 as c1, 
  ref_4.student_id4 as c2, 
  subq_1.c0 as c3, 
  case when subq_0.c0 XOR
-- 1025125849
 atan2
-- 1923744725
(
        ref_8.student_id,
        ref_1.ttt) then ref_1.student_id4 else ref_1.student_id4 end
     as c4, 
  subq_0.c0 as c5, 
  ref_4.xxxxxxxx as c6, 
  subq_1.c0 as c7, 
  93 as c8, 
  ref_7.xxxxxxxx as c9, 
  ref_7.ttt as c10
from 
  (select  
              ref_0.student_id4 as c0
            from 
              students3 as ref_0
            where (ref_0.ttt !=
-- 1714636915
 ref_0.student_id4) 
              and (ref_0.ttt %
-- 2089018456
 ref_0.student_id4)) as subq_0
        inner join students3 as ref_1
        on (ref_1.ttt &
-- 1632621729
 ref_1.ttt)
      right join students as ref_2
        left join students3 as ref_3
          inner join students3 as ref_4
          on (ref_3.xxxxxxxx XOR
-- 1584710873
 ref_4.student_id4)
        on (ref_4.ttt &
-- 1548233367
 ref_3.xxxxxxxx)
      on (ref_3.ttt is not NULL)
    right join (select  
            ref_5.xxxxxxxx as c0, 
            ref_5.xxxxxxxx as c1
          from 
            students3 as ref_5
          where EXISTS (
            select  
                ref_5.ttt as c0
              from 
                students3 as ref_6
              where (1<>1))) as subq_1
      inner join students3 as ref_7
        inner join students as ref_8
        on ((ref_7.xxxxxxxx ||
-- 927376882
 ref_8.student_id3) 
            and ((ref_7.ttt ^
-- 2077211388
 ref_7.xxxxxxxx) 
              or (ref_7.xxxxxxxx MOD
-- 2002495425
 ref_7.student_id4)))
      on (ref_8.student_id3 XOR
-- 1025125849
 ref_7.student_id4)
    on (subq_1.c1 XOR
-- 1584710873
 ref_8.student_id2)
where ref_3.ttt <>
-- 1238433452
 VALUES
-- 425380177
(
    ref_4.ttt)