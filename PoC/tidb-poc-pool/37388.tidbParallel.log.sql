select  
  26 as c0, 
  subq_2.c4 as c1, 
  ref_3.student_id3 as c2, 
  subq_0.c5 as c3
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id as c1, 
          ref_1.ttt as c2, 
          ref_0.student_id3 as c3, 
          ref_1.xxxxxxxx as c4, 
          ref_0.student_id as c5, 
          ref_1.ttt as c6, 
          ref_1.xxxxxxxx as c7, 
          ref_0.student_id as c8, 
          ref_1.xxxxxxxx as c9, 
          ref_1.xxxxxxxx as c10, 
          ref_1.xxxxxxxx as c11, 
          ref_0.student_id2 as c12, 
          ref_0.student_id3 as c13
        from 
          students as ref_0
            right join students3 as ref_1
            on (ref_0.student_id3 = ref_1.student_id4 )
        where ref_1.ttt ||
-- 276531521
 ref_1.ttt) as subq_0
    inner join (select  
              ref_2.student_id as c0, 
              ref_2.student_id3 as c1
            from 
              students as ref_2
            where ref_2.student_id is not NULL) as subq_1
        right join students as ref_3
        on (subq_1.c0 = ref_3.student_id )
      left join (select  
            ref_4.student_id4 as c0, 
            ref_4.student_id4 as c1, 
            (select student_id3 from students)
               as c2, 
            ref_4.student_id4 as c3, 
            ref_4.ttt as c4, 
            70 as c5, 
            ref_4.student_id4 as c6, 
            ref_4.ttt as c7, 
            ref_4.ttt as c8, 
            12 as c9
          from 
            students3 as ref_4
          where ((ref_4.ttt is NULL) 
              or (ref_4.student_id4 is not NULL)) 
            or (ref_4.ttt AND
-- 1765664801
 ref_4.student_id4)) as subq_2
      on ((select xxxxxxxx from students3)
             AND
-- 614773703
 (select ttt from students3)
            )
    on (subq_2.c7 ^
-- 2090362259
 subq_0.c6)
where (ref_3.student_id2 >=
-- 1606046885
 VALUES
-- 1317437897
(
      subq_2.c9)) 
  or ((64 OR
-- 111512477
 subq_0.c11) 
    or (subq_0.c7 %
-- 494427558
 subq_0.c2))