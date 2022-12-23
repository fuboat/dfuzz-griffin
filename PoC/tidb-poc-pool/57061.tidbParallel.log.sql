select  
  ref_0.xxxxxxxx as c0, 
  nullif(subq_2.c4,
    UCASE
-- 1797560228
(
      subq_0.c9)) as c1, 
  UNHEX
-- 1613909962
(
    subq_0.c9) as c2, 
  JSON_KEYS
-- 425719076
(
    nullif(subq_0.c3,
      subq_1.c3),
    null) as c3, 
  case when (subq_1.c8 is not NULL) 
      or ((1<>1)) then subq_2.c2 else subq_2.c2 end
     as c4
from 
  students3 as ref_0
    inner join (select  
            ref_1.student_id4 as c0, 
            ref_2.ttt as c1, 
            ref_1.xxxxxxxx as c2, 
            ref_2.student_id4 as c3, 
            ref_2.ttt as c4, 
            ref_1.xxxxxxxx as c5, 
            ref_2.student_id4 as c6, 
            ref_2.ttt as c7, 
            ref_2.student_id4 as c8, 
            ref_1.xxxxxxxx as c9, 
            ref_2.ttt as c10, 
            ref_1.student_id4 as c11, 
            ref_2.xxxxxxxx as c12, 
            ref_1.ttt as c13
          from 
            students3 as ref_1
              inner join students3 as ref_2
              on (ref_2.xxxxxxxx /
-- 1709936136
 ref_1.student_id4)
          where ref_2.ttt ^
-- 791018654
 ref_2.ttt) as subq_0
      inner join (select  
              ref_3.student_id4 as c0, 
              ref_3.xxxxxxxx as c1, 
              ref_3.student_id4 as c2, 
              ref_3.student_id4 as c3, 
              ref_3.student_id4 as c4, 
              ref_3.xxxxxxxx as c5, 
              ref_3.xxxxxxxx as c6, 
              ref_3.xxxxxxxx as c7, 
              ref_3.ttt as c8, 
              ref_3.ttt as c9, 
              ref_3.student_id4 as c10, 
              ref_3.xxxxxxxx as c11, 
              ref_3.ttt as c12, 
              ref_3.student_id4 as c13, 
              ref_3.student_id4 as c14
            from 
              students3 as ref_3
            where EXISTS (
              select  
                  ref_3.xxxxxxxx as c0, 
                  ref_4.student_id3 as c1, 
                  ref_3.student_id4 as c2, 
                  ref_4.student_id as c3, 
                  ref_4.student_id3 as c4, 
                  ref_3.xxxxxxxx as c5, 
                  ref_4.student_id3 as c6, 
                  ref_3.student_id4 as c7, 
                  ref_3.ttt as c8, 
                  ref_3.ttt as c9, 
                  ref_3.xxxxxxxx as c10, 
                  ref_4.student_id3 as c11, 
                  ref_3.student_id4 as c12, 
                  ref_3.student_id4 as c13, 
                  ref_3.student_id4 as c14
                from 
                  students as ref_4
                where EXISTS (
                  select  
                      ref_3.ttt as c0
                    from 
                      students3 as ref_5
                    where (1=1)))) as subq_1
        right join (select  
              ref_6.xxxxxxxx as c0, 
              ref_6.xxxxxxxx as c1, 
              ref_6.student_id4 as c2, 
              ref_6.ttt as c3, 
              ref_6.ttt as c4, 
              ref_6.ttt as c5, 
              ref_6.ttt as c6, 
              ref_6.ttt as c7, 
              ref_6.student_id4 as c8
            from 
              students3 as ref_6
            where ref_6.ttt ^
-- 495169080
 ref_6.student_id4) as subq_2
        on ((select student_id4 from students3)
               %
-- 498900178
 subq_2.c7)
      on (subq_0.c5 is NULL)
    on (VALUES
-- 63924138
(
          subq_0.c13) <=
-- 207805037
 subq_1.c6)
where subq_0.c0 /
-- 296638053
 subq_1.c6