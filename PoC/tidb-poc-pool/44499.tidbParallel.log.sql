select  
  ref_1.student_id2 as c0, 
  subq_1.c1 as c1
from 
  students as ref_0
        inner join students as ref_1
          inner join (select  
                ref_2.ttt as c0, 
                (select ttt from students3)
                   as c1, 
                ref_2.student_id4 as c2, 
                20 as c3, 
                ref_2.ttt as c4, 
                ref_2.ttt as c5, 
                ref_2.ttt as c6, 
                ref_2.ttt as c7
              from 
                students3 as ref_2
              where ref_2.ttt !=
-- 1804289383
 ref_2.ttt) as subq_0
          on (subq_0.c5 <
-- 680466996
 (select xxxxxxxx from students3)
                )
        on ((select xxxxxxxx from students3)
               &
-- 2040651434
 (select xxxxxxxx from students3)
              )
      right join students3 as ref_3
      on ((1<>1))
    inner join (select  
          ref_4.xxxxxxxx as c0, 
          (select student_id4 from students3)
             as c1, 
          ref_5.student_id3 as c2, 
          ref_5.student_id3 as c3, 
          ref_5.student_id as c4, 
          ref_4.student_id4 as c5, 
          (select xxxxxxxx from students3)
             as c6, 
          ref_4.ttt as c7
        from 
          students3 as ref_4
            right join students as ref_5
            on ((1<>1))
        where (ref_5.student_id is not NULL) 
          and (ref_4.ttt OR
-- 1877565100
 ref_4.ttt)) as subq_1
    on (abs
-- 329052918
(
          subq_1.c7) >
-- 1682085273
 subq_1.c5)
where (power
-- 2099881530
(
      subq_0.c4,
      ref_3.ttt) <>
-- 437116466
 VALUES
-- 336428585
(
      ref_3.xxxxxxxx)) 
  or (subq_1.c2 is NULL)