select  
  subq_1.c5 as c0, 
  coalesce(subq_1.c6,
    subq_1.c8) as c1, 
  subq_2.c3 as c2
from 
  (select  
          subq_0.c5 as c0, 
          subq_0.c1 as c1, 
          (select xxxxxxxx from students3)
             as c2, 
          92 as c3, 
          subq_0.c2 as c4, 
          (select xxxxxxxx from students3)
             as c5, 
          subq_0.c6 as c6, 
          subq_0.c6 as c7, 
          100 as c8
        from 
          (select  
                ref_0.student_id as c0, 
                ref_0.student_id3 as c1, 
                ref_0.student_id2 as c2, 
                ref_0.student_id as c3, 
                ref_0.student_id as c4, 
                ref_0.student_id2 as c5, 
                ref_0.student_id2 as c6, 
                ref_0.student_id2 as c7, 
                ref_0.student_id2 as c8
              from 
                students as ref_0
              where ((select xxxxxxxx from students3)
                     <=
-- 1665947468
 null) 
                or (ref_0.student_id2 >=
-- 150517567
 (select xxxxxxxx from students3)
                    )) as subq_0
        where (select xxxxxxxx from students3)
             %
-- 572660336
 subq_0.c3) as subq_1
    inner join (select  
          ref_2.ttt as c0, 
          90 as c1, 
          ref_1.student_id2 as c2, 
          ref_2.student_id4 as c3
        from 
          students as ref_1
              left join students3 as ref_2
              on (ref_2.xxxxxxxx XOR
-- 553160358
 ref_2.ttt)
            right join students as ref_3
              right join students3 as ref_4
              on ((ref_3.student_id *
-- 150122846
 ref_4.ttt) 
                  and ((ref_4.student_id4 is NULL) 
                    or (ref_4.ttt ||
-- 703550253
 ref_4.xxxxxxxx)))
            on (ref_1.student_id3 is NULL)
        where ref_1.student_id |
-- 378469911
 ref_4.ttt) as subq_2
    on (subq_2.c0 =
-- 697517721
 subq_1.c0)
where subq_2.c0 =
-- 1070575321
 VALUES
-- 1517358825
(
    subq_1.c2)