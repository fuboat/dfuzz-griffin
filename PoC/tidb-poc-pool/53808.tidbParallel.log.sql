select  
  (select student_id4 from students3)
     as c0
from 
  (select  
            ref_0.student_id as c0, 
            ref_0.student_id3 as c1, 
            (select student_id from students)
               as c2, 
            ref_0.student_id as c3, 
            ref_0.student_id as c4, 
            ref_0.student_id as c5, 
            ref_0.student_id as c6, 
            ref_0.student_id3 as c7, 
            76 as c8, 
            ref_0.student_id as c9, 
            ref_0.student_id3 as c10, 
            ref_0.student_id3 as c11, 
            ref_0.student_id as c12, 
            ref_0.student_id3 as c13, 
            ref_0.student_id2 as c14, 
            ref_0.student_id3 as c15, 
            ref_0.student_id as c16
          from 
            students as ref_0
          where null <=
-- 1569229320
 ref_0.student_id2) as subq_0
      left join (select distinct 
            ref_1.student_id3 as c0, 
            ref_1.student_id3 as c1, 
            ref_1.student_id2 as c2, 
            ref_1.student_id2 as c3, 
            ref_1.student_id as c4, 
            ref_1.student_id as c5, 
            ref_1.student_id2 as c6
          from 
            students as ref_1
          where (select xxxxxxxx from students3)
               *
-- 2142757034
 (select ttt from students3)
              ) as subq_1
      on ((null &
-- 1036140795
 subq_0.c4) 
          or (null =
-- 1797073940
 (select xxxxxxxx from students3)
              ))
    inner join (select  
            ref_2.student_id3 as c0, 
            ref_2.student_id2 as c1, 
            ref_2.student_id as c2, 
            42 as c3, 
            ref_2.student_id2 as c4, 
            ref_2.student_id as c5, 
            ref_2.student_id2 as c6, 
            ref_2.student_id as c7, 
            ref_2.student_id2 as c8, 
            ref_2.student_id as c9, 
            ref_2.student_id2 as c10
          from 
            students as ref_2
          where ((1<>1)) 
            and (null AND
-- 425245975
 ref_2.student_id)) as subq_2
      left join (select  
            ref_4.ttt as c0, 
            ref_3.student_id4 as c1, 
            36 as c2, 
            ref_4.xxxxxxxx as c3, 
            ref_4.student_id4 as c4
          from 
            students3 as ref_3
              right join students3 as ref_4
              on (ref_3.ttt OR
-- 1788014412
 ref_4.xxxxxxxx)
          where ref_4.ttt >=
-- 982936784
 ref_3.ttt) as subq_3
      on (subq_2.c0 is NULL)
    on (subq_3.c3 =
-- 1896306640
 subq_3.c3)
where case when VALUES
-- 561900975
(
        subq_3.c3) /
-- 1351797369
 subq_3.c3 then subq_3.c3 else subq_3.c3 end
     &
-- 1036140795
 subq_1.c1