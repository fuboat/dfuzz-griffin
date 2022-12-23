select  
  (select student_id4 from students3)
     as c0, 
  subq_0.c2 as c1, 
  nullif(subq_0.c7,
    ref_3.student_id3) as c2, 
  ref_3.student_id3 as c3, 
  subq_0.c5 as c4, 
  ref_3.student_id2 as c5, 
  STR_TO_DATE
-- 584919770
(
    subq_0.c9,
    subq_0.c11) as c6, 
  COALESCE
-- 1750175890
(
    subq_0.c6) as c7, 
  coalesce(ref_3.student_id3,
    subq_0.c13) as c8, 
  subq_0.c8 as c9, 
  subq_0.c11 as c10, 
  subq_0.c2 as c11, 
  subq_0.c3 as c12, 
  case when JSON_EXTRACT
-- 1119108354
(
        JSON_REMOVE
-- 14154863
(
          subq_0.c7,
          subq_0.c8),
        (select student_id4 from students3)
          ) <=
-- 1016536753
 subq_0.c11 then 36 else 36 end
     as c13, 
  ref_3.student_id3 as c14, 
  case when subq_0.c8 *
-- 2115172467
 subq_0.c8 then case when (1=1) then ref_3.student_id3 else ref_3.student_id3 end
       else case when (1=1) then ref_3.student_id3 else ref_3.student_id3 end
       end
     as c15, 
  coalesce(subq_0.c1,
    subq_0.c1) as c16, 
  ref_3.student_id as c17, 
  subq_0.c6 as c18, 
  subq_0.c2 as c19
from 
  (select  
          ref_2.xxxxxxxx as c0, 
          ref_1.student_id4 as c1, 
          ref_1.xxxxxxxx as c2, 
          ref_0.student_id as c3, 
          ref_2.xxxxxxxx as c4, 
          ref_0.student_id as c5, 
          ref_2.xxxxxxxx as c6, 
          ref_0.student_id as c7, 
          ref_1.ttt as c8, 
          (select student_id4 from students3)
             as c9, 
          ref_0.student_id3 as c10, 
          ref_2.ttt as c11, 
          ref_1.student_id4 as c12, 
          ref_2.student_id4 as c13
        from 
          students as ref_0
            right join students3 as ref_1
              inner join students3 as ref_2
              on (ref_2.ttt XOR
-- 998256876
 ref_2.student_id4)
            on (ref_2.xxxxxxxx is NULL)
        where ref_1.xxxxxxxx XOR
-- 433142383
 ref_1.xxxxxxxx) as subq_0
    right join students as ref_3
    on (subq_0.c1 = ref_3.student_id )
where ((subq_0.c8 /
-- 373768766
 (select student_id4 from students3)
        ) 
    or (subq_0.c8 =
-- 2040718861
 (select xxxxxxxx from students3)
        )) 
  and ((VALUES
-- 150350359
(
        subq_0.c2) <=
-- 125499895
 subq_0.c3) 
    and (subq_0.c8 *
-- 2115172467
 subq_0.c11))