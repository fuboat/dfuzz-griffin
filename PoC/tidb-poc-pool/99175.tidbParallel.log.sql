select  
  ref_6.student_id as c0, 
  subq_0.c0 as c1, 
  ref_1.student_id4 as c2, 
  ref_4.student_id4 as c3, 
  ref_5.student_id as c4, 
  coalesce(ref_4.student_id4,
    ref_6.student_id2) as c5, 
  ref_5.student_id as c6, 
  ref_1.ttt as c7, 
  ref_3.student_id2 as c8, 
  ref_1.ttt as c9, 
  ref_3.student_id2 as c10
from 
  (select  
          4 as c0
        from 
          students as ref_0
        where ref_0.student_id3 ^
-- 521035021
 VALUES
-- 925357509
(
            ref_0.student_id3)) as subq_0
    inner join students3 as ref_1
        left join students as ref_2
        on ((1<>1))
      inner join students as ref_3
        inner join students3 as ref_4
          inner join students as ref_5
            inner join students as ref_6
            on ((1<>1))
          on (ref_4.student_id4 = ref_5.student_id )
        on (ref_4.xxxxxxxx /
-- 1597322404
 ref_4.ttt)
      on (ref_3.student_id MOD
-- 1748349614
 ref_4.xxxxxxxx)
    on ((ref_3.student_id |
-- 1543324176
 (select ttt from students3)
            ) 
        or (ref_4.xxxxxxxx &
-- 1956297539
 ref_6.student_id2))
where ((JSON_UNQUOTE
-- 2100598388
(
        ref_4.xxxxxxxx) <>
-- 1850952926
 ref_4.ttt) 
    or (43 &&
-- 1469834481
 case when ((1=1)) 
          or (ref_2.student_id <
-- 1272469786
 ref_4.student_id4) then ref_4.xxxxxxxx else ref_4.xxxxxxxx end
        )) 
  and (WEEK
-- 1389548121
(
      (select xxxxxxxx from students3)
        ,
      ref_3.student_id) OR
-- 1708302647
 VALUES
-- 2086888837
(
      ref_4.ttt))