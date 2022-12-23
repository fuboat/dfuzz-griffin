select  
  ref_2.student_id as c0, 
  ref_1.student_id2 as c1, 
  ref_1.student_id as c2, 
  SEC_TO_TIME
-- 42168754
(
    ref_1.student_id3) as c3, 
  ref_3.student_id2 as c4, 
  ref_1.student_id as c5, 
  subq_0.c1 as c6, 
  ref_1.student_id as c7, 
  5 as c8, 
  YEARWEEK
-- 1311572935
(
    ref_1.student_id2) as c9, 
  ref_4.student_id3 as c10, 
  case when subq_0.c1 %
-- 684714733
 null then ref_1.student_id else ref_1.student_id end
     as c11, 
  ref_1.student_id2 as c12, 
  octet_length
-- 543655053
(
    subq_0.c0) as c13, 
  ref_3.student_id2 as c14
from 
  (select  
            ref_0.ttt as c0, 
            ref_0.ttt as c1, 
            ref_0.xxxxxxxx as c2, 
            ref_0.ttt as c3, 
            ref_0.student_id4 as c4, 
            ref_0.ttt as c5
          from 
            students3 as ref_0
          where ref_0.ttt ||
-- 1126737257
 ref_0.student_id4) as subq_0
      inner join students as ref_1
        right join students as ref_2
          inner join students as ref_3
          on (null &&
-- 1582856128
 ref_3.student_id)
        on (null *
-- 296638053
 (select xxxxxxxx from students3)
              )
      on (ref_2.student_id2 ^
-- 484763967
 subq_0.c2)
    inner join students as ref_4
    on (ref_3.student_id3 = ref_4.student_id )
where VALUES
-- 1961205062
(
    ref_4.student_id) LIKE
-- 494106348
 AES_DECRYPT
-- 640687167
(
    subq_0.c2,
    subq_0.c0)