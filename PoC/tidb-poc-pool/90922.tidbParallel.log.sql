select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1, 
  subq_0.c0 as c2, 
  ref_5.student_id4 as c3, 
  subq_0.c0 as c4, 
  ref_5.xxxxxxxx as c5, 
  subq_0.c0 as c6, 
  subq_0.c1 as c7, 
  subq_0.c0 as c8, 
  subq_0.c0 as c9, 
  ref_5.ttt as c10, 
  ref_5.xxxxxxxx as c11, 
  ref_5.ttt as c12, 
  subq_0.c1 as c13, 
  ref_5.ttt as c14, 
  subq_0.c0 as c15, 
  MAKEDATE
-- 1449052630
(
    SUBTIME
-- 2026147997
(
      subq_0.c0,
      ref_5.xxxxxxxx),
    STR_TO_DATE
-- 1699717041
(
      ref_5.ttt,
      ref_5.student_id4)) as c16, 
  ref_5.xxxxxxxx as c17
from 
  (select  
          ref_1.student_id3 as c0, 
          ref_4.student_id4 as c1
        from 
          students as ref_0
            left join students as ref_1
              left join students3 as ref_2
                  inner join students3 as ref_3
                  on (ref_2.xxxxxxxx AND
-- 2012422292
 ref_2.xxxxxxxx)
                inner join students3 as ref_4
                on (ref_2.xxxxxxxx = ref_4.xxxxxxxx )
              on ((1=1))
            on (ref_0.student_id2 = ref_1.student_id )
        where ref_3.ttt MOD
-- 1921633998
 ref_4.xxxxxxxx) as subq_0
    left join students3 as ref_5
    on (ref_5.student_id4 is NULL)
where ref_5.xxxxxxxx <>
-- 1827462271
 JSON_MERGE_PATCH
-- 1783122045
(
    VALUES
-- 907092923
(
      ref_5.xxxxxxxx),
    71)