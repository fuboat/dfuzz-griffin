select  
  subq_0.c3 as c0, 
  coalesce(subq_0.c7,
    ref_2.ttt) as c1, 
  ref_8.xxxxxxxx as c2, 
  case when nullif(subq_0.c2,
        case when subq_0.c0 AND
-- 532934577
 subq_0.c1 then ref_7.xxxxxxxx else ref_7.xxxxxxxx end
          ) <
-- 1505188091
 ref_8.ttt then ref_1.student_id3 else ref_1.student_id3 end
     as c3, 
  ref_0.student_id4 as c4, 
  19 as c5, 
  ref_5.ttt as c6, 
  ref_2.ttt as c7, 
  ref_1.student_id3 as c8
from 
  students3 as ref_0
        right join students as ref_1
          left join students3 as ref_2
              left join students as ref_3
              on (ref_2.student_id4 *
-- 1140551921
 ref_3.student_id)
            left join students as ref_4
              left join students3 as ref_5
              on (((1=1)) 
                  or (ref_4.student_id3 OR
-- 157207535
 ref_5.xxxxxxxx))
            on (ref_5.ttt >
-- 2044835613
 ref_2.xxxxxxxx)
          on ((ref_2.xxxxxxxx is not NULL) 
              and (((select xxxxxxxx from students3)
                     >=
-- 1987521497
 ref_2.ttt) 
                or ((1<>1))))
        on (ref_1.student_id3 <=
-- 592164090
 ref_2.ttt)
      inner join (select  
              ref_6.xxxxxxxx as c0, 
              ref_6.ttt as c1, 
              ref_6.xxxxxxxx as c2, 
              42 as c3, 
              ref_6.xxxxxxxx as c4, 
              ref_6.xxxxxxxx as c5, 
              ref_6.ttt as c6, 
              ref_6.ttt as c7
            from 
              students3 as ref_6
            where ref_6.ttt %
-- 133319862
 ref_6.xxxxxxxx) as subq_0
        left join students3 as ref_7
        on (subq_0.c4 is NULL)
      on ((1=1))
    inner join students3 as ref_8
    on ((ref_0.student_id4 MOD
-- 1166377433
 ref_2.student_id4) 
        and (ref_1.student_id3 LIKE
-- 1857276549
 subq_0.c1))
where right
-- 119317003
(
    subq_0.c1,
    UNHEX
-- 2122053552
(
      VALUES
-- 844988156
(
        subq_0.c4))) /
-- 1062526110
 (select xxxxxxxx from students3)
    