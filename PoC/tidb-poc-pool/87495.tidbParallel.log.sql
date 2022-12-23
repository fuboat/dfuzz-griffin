select  
  subq_1.c0 as c0, 
  nullif(ref_0.student_id4,
    subq_0.c14) as c1, 
  case when ref_0.ttt OR
-- 1651972386
 subq_0.c0 then subq_0.c10 else subq_0.c10 end
     as c2, 
  case when nullif(subq_1.c0,
        AES_DECRYPT
-- 1688266505
(
          subq_1.c0,
          ref_0.xxxxxxxx)) ^
-- 1536932342
 subq_0.c1 then ref_0.student_id4 else ref_0.student_id4 end
     as c3, 
  ref_0.ttt as c4, 
  ref_0.ttt as c5, 
  subq_0.c3 as c6
from 
  students3 as ref_0
    right join (select  
            21 as c0, 
            ref_1.student_id3 as c1, 
            ref_1.student_id3 as c2, 
            ref_1.student_id as c3, 
            ref_1.student_id2 as c4, 
            ref_1.student_id as c5, 
            ref_1.student_id2 as c6, 
            ref_1.student_id2 as c7, 
            ref_1.student_id2 as c8, 
            ref_1.student_id3 as c9, 
            ref_1.student_id as c10, 
            ref_1.student_id2 as c11, 
            ref_1.student_id2 as c12, 
            ref_1.student_id as c13, 
            ref_1.student_id2 as c14
          from 
            students as ref_1
          where null ^
-- 1883271621
 null) as subq_0
      inner join (select  
            ref_2.xxxxxxxx as c0
          from 
            students3 as ref_2
              inner join students as ref_3
              on (ref_2.xxxxxxxx =
-- 867769063
 ref_2.ttt)
          where (ref_3.student_id3 *
-- 846404357
 ref_2.ttt) 
            and (ref_3.student_id LIKE
-- 2069701101
 ref_2.ttt)) as subq_1
      on (subq_0.c2 is not NULL)
    on (subq_0.c9 ^
-- 893764120
 (select xxxxxxxx from students3)
          )
where case when (ref_0.ttt OR
-- 1651972386
 subq_0.c12) 
      or (VALUES
-- 507139204
(
          ref_0.xxxxxxxx) ||
-- 1056677006
 CONCAT
-- 762265225
(
          ref_0.ttt,
          subq_1.c0)) then subq_0.c9 else subq_0.c9 end
     |
-- 1997343155
 ref_0.ttt