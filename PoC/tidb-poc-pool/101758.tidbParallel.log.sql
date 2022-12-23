select  
  ref_1.student_id3 as c0, 
  subq_1.c0 as c1, 
  case when (ref_6.student_id4 LIKE
-- 1476557073
 ref_6.ttt) 
      or (ref_1.student_id2 *
-- 2011134716
 JSON_ARRAY
-- 1947380602
(
          ref_6.ttt,
          subq_1.c1)) then subq_1.c1 else subq_1.c1 end
     as c2, 
  case when ref_1.student_id ||
-- 2059170461
 subq_0.c0 then ref_6.student_id4 else ref_6.student_id4 end
     as c3, 
  ref_5.student_id3 as c4, 
  57 as c5, 
  subq_0.c0 as c6, 
  6 as c7, 
  ref_1.student_id2 as c8, 
  ref_1.student_id3 as c9, 
  subq_1.c2 as c10, 
  BENCHMARK
-- 1614925966
(
    case when (ref_1.student_id <
-- 778371206
 ref_6.ttt) 
        or (subq_0.c0 XOR
-- 450624808
 subq_1.c2) then ref_6.ttt else ref_6.ttt end
      ,
    ADDTIME
-- 1077691605
(
      ref_6.ttt,
      subq_0.c0)) as c11, 
  subq_1.c1 as c12, 
  ref_6.ttt as c13
from 
  (select  
            (select xxxxxxxx from students3)
               as c0
          from 
            students3 as ref_0
          where ref_0.xxxxxxxx is NULL) as subq_0
      inner join students as ref_1
      on (TO_SECONDS
-- 798553982
(
            ref_1.student_id3) *
-- 1607021784
 subq_0.c0)
    left join (select  
              ref_3.student_id as c0, 
              ref_3.student_id2 as c1, 
              ref_2.student_id3 as c2
            from 
              students as ref_2
                  inner join students as ref_3
                  on ((select xxxxxxxx from students3)
                         <>
-- 460855525
 null)
                inner join students3 as ref_4
                on (ref_2.student_id *
-- 2011134716
 ref_3.student_id3)
            where ref_2.student_id ||
-- 2059170461
 ref_4.xxxxxxxx) as subq_1
        inner join students as ref_5
        on (subq_1.c2 = ref_5.student_id )
      inner join students3 as ref_6
      on (ref_6.ttt =
-- 72778596
 ref_6.ttt)
    on (ref_6.ttt &&
-- 637594307
 ref_5.student_id)
where VALUES
-- 586715408
(
    ref_5.student_id2) |
-- 902504178
 ref_6.ttt