select  
  subq_0.c4 as c0, 
  subq_1.c8 as c1, 
  subq_1.c8 as c2, 
  subq_0.c1 as c3, 
  subq_1.c3 as c4, 
  case when subq_1.c7 <>
-- 436829557
 subq_1.c13 then subq_1.c4 else subq_1.c4 end
     as c5, 
  subq_1.c1 as c6, 
  subq_0.c8 as c7, 
  subq_1.c0 as c8, 
  subq_1.c14 as c9, 
  coalesce(subq_1.c12,
    subq_1.c13) as c10, 
  subq_0.c9 as c11, 
  floor
-- 419806708
(
    (select student_id4 from students3)
      ) as c12, 
  subq_0.c10 as c13, 
  subq_0.c4 as c14, 
  subq_1.c8 as c15, 
  case when ((1<>1)) 
      and (subq_1.c12 =
-- 1334282987
 subq_0.c8) then subq_0.c5 else subq_0.c5 end
     as c16
from 
  (select  
          ref_0.student_id3 as c0, 
          (select student_id4 from students3)
             as c1, 
          ref_0.student_id2 as c2, 
          5 as c3, 
          ref_0.student_id3 as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id2 as c7, 
          ref_0.student_id as c8, 
          ref_0.student_id3 as c9, 
          ref_0.student_id3 as c10, 
          58 as c11
        from 
          students as ref_0
        where EXISTS (
          select  
              ref_0.student_id3 as c0, 
              ref_1.student_id3 as c1, 
              ref_1.student_id3 as c2, 
              ref_0.student_id as c3, 
              ref_0.student_id as c4, 
              ref_0.student_id as c5, 
              ref_1.student_id3 as c6, 
              ref_0.student_id2 as c7, 
              ref_1.student_id2 as c8, 
              ref_1.student_id3 as c9, 
              ref_1.student_id3 as c10, 
              ref_0.student_id as c11, 
              ref_1.student_id3 as c12, 
              ref_1.student_id as c13
            from 
              students as ref_1
            where null /
-- 1465865002
 ref_1.student_id2)) as subq_0
    left join (select  
          ref_2.xxxxxxxx as c0, 
          ref_2.student_id4 as c1, 
          ref_3.xxxxxxxx as c2, 
          ref_3.student_id4 as c3, 
          ref_3.xxxxxxxx as c4, 
          ref_3.ttt as c5, 
          ref_2.xxxxxxxx as c6, 
          ref_3.ttt as c7, 
          ref_2.student_id4 as c8, 
          ref_3.ttt as c9, 
          ref_3.student_id4 as c10, 
          ref_2.student_id4 as c11, 
          ref_2.ttt as c12, 
          ref_3.ttt as c13, 
          coalesce(ref_3.xxxxxxxx,
            ref_2.xxxxxxxx) as c14
        from 
          students3 as ref_2
            right join students3 as ref_3
            on (ref_3.student_id4 is NULL)
        where ref_2.ttt AND
-- 670269905
 ref_3.student_id4) as subq_1
    on (subq_1.c9 LIKE
-- 779978004
 subq_1.c6)
where json_object
-- 363991926
(
    case when subq_1.c12 >
-- 1551167996
 subq_0.c4 then subq_1.c7 else subq_1.c7 end
      ,
    subq_0.c8) /
-- 1539519354
 VALUES
-- 1338067256
(
    subq_1.c0)