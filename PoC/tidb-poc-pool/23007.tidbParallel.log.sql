select  
  subq_0.c0 as c0, 
  44 as c1, 
  case when (3 is NULL) 
      and (ref_2.xxxxxxxx =
-- 1820456432
 nullif(ref_4.student_id3,
          subq_0.c4)) then subq_1.c1 else subq_1.c1 end
     as c2, 
  IFNULL
-- 1069110270
(
    ref_2.xxxxxxxx,
    subq_0.c9) as c3
from 
  (select  
            ref_0.ttt as c0, 
            ref_0.ttt as c1, 
            ref_0.ttt as c2, 
            ref_0.xxxxxxxx as c3, 
            (select student_id4 from students3)
               as c4, 
            (select xxxxxxxx from students3)
               as c5, 
            ref_0.xxxxxxxx as c6, 
            ref_0.student_id4 as c7, 
            ref_0.ttt as c8, 
            (select ttt from students3)
               as c9, 
            ref_0.ttt as c10
          from 
            students3 as ref_0
          where ref_0.student_id4 is NULL) as subq_0
      inner join (select  
              ref_1.student_id3 as c0, 
              ref_1.student_id2 as c1
            from 
              students as ref_1
            where (1<>1)) as subq_1
        right join students3 as ref_2
        on ((subq_1.c0 AND
-- 533484833
 ref_2.xxxxxxxx) 
            or ((subq_1.c0 |
-- 491944264
 ref_2.xxxxxxxx) 
              and ((((EXISTS (
                      select  
                          subq_1.c1 as c0, 
                          30 as c1, 
                          (select student_id2 from students)
                             as c2, 
                          (select student_id3 from students)
                             as c3, 
                          subq_1.c0 as c4, 
                          ref_2.ttt as c5
                        from 
                          students as ref_3
                        where (1<>1))) 
                    or (ref_2.xxxxxxxx <
-- 166784600
 ref_2.xxxxxxxx)) 
                  or (subq_1.c1 /
-- 1952822940
 ref_2.xxxxxxxx)) 
                and (subq_1.c1 is not NULL))))
      on (subq_0.c8 %
-- 376291125
 subq_0.c7)
    right join students as ref_4
    on (subq_0.c3 LIKE
-- 1738912494
 subq_0.c2)
where coalesce(ref_2.xxxxxxxx,
    subq_0.c5) LIKE
-- 996947684
 VALUES
-- 943639044
(
    ref_4.student_id)