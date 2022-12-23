select  
  subq_0.c10 as c0
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id as c1, 
          (select student_id3 from students)
             as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id as c7, 
          ref_0.student_id2 as c8, 
          ref_0.student_id3 as c9, 
          ref_0.student_id2 as c10, 
          ref_0.student_id as c11, 
          19 as c12, 
          ref_0.student_id3 as c13, 
          ref_0.student_id3 as c14
        from 
          students as ref_0
        where ref_0.student_id3 OR
-- 1765097602
 case when ref_0.student_id3 &
-- 645202512
 ref_0.student_id then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ) as subq_0
    inner join students3 as ref_1
        inner join (select  
              ref_2.student_id3 as c0, 
              ref_2.student_id as c1, 
              36 as c2, 
              ref_2.student_id3 as c3, 
              ref_2.student_id2 as c4
            from 
              students as ref_2
            where ref_2.student_id3 is not NULL) as subq_1
        on (ref_1.xxxxxxxx <>
-- 346212866
 subq_1.c2)
      inner join students3 as ref_3
        left join (select  
              ref_4.ttt as c0, 
              ref_4.ttt as c1, 
              ref_4.xxxxxxxx as c2, 
              ref_4.xxxxxxxx as c3
            from 
              students3 as ref_4
            where ref_4.ttt >=
-- 291123519
 ref_4.student_id4) as subq_2
        on ((1<>1))
      on (subq_1.c0 ||
-- 266510489
 subq_1.c2)
    on (ref_3.ttt <=
-- 642527007
 ref_3.ttt)
where ref_1.ttt AND
-- 1870912643
 case when subq_2.c2 %
-- 397461481
 VALUES
-- 1830354908
(
        ref_1.xxxxxxxx) then (select ttt from students3)
       else (select ttt from students3)
       end
    