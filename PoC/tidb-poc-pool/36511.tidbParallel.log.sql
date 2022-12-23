select  
  ref_8.student_id4 as c0, 
  ref_6.student_id as c1, 
  ref_8.student_id4 as c2, 
  40 as c3, 
  ref_8.xxxxxxxx as c4
from 
  (select  
          ref_0.ttt as c0, 
          (select student_id3 from students)
             as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.student_id4 as c3, 
          ref_0.student_id4 as c4, 
          ref_0.ttt as c5, 
          ref_0.student_id4 as c6, 
          ref_0.student_id4 as c7, 
          ref_0.ttt as c8, 
          ref_0.ttt as c9, 
          ref_0.ttt as c10, 
          ref_0.ttt as c11
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx |
-- 1121659524
 ref_0.xxxxxxxx) as subq_0
    inner join students as ref_1
      left join students as ref_2
          inner join students3 as ref_3
            inner join students as ref_4
              left join students3 as ref_5
              on ((1<>1))
            on ((1=1))
          on ((select student_id3 from students)
                 is not NULL)
        left join students as ref_6
            left join students as ref_7
            on ((1<>1))
          inner join students3 as ref_8
          on (ref_8.xxxxxxxx =
-- 867769063
 ref_6.student_id3)
        on (ref_5.xxxxxxxx is not NULL)
      on ((1=1))
    on (ref_3.ttt ||
-- 314219929
 ref_8.student_id4)
where VALUES
-- 1446072831
(
    subq_0.c11) %
-- 334001460
 case when nullif(subq_0.c8,
        subq_0.c9) MOD
-- 1030397210
 ref_3.xxxxxxxx then ref_7.student_id else ref_7.student_id end
    