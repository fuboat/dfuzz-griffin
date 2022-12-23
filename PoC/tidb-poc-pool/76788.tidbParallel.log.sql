select  
  (select student_id3 from students)
     as c0, 
  subq_1.c10 as c1, 
  subq_0.c1 as c2, 
  coalesce(subq_0.c0,
    95) as c3, 
  subq_1.c8 as c4, 
  subq_0.c0 as c5, 
  (select ttt from students3)
     as c6, 
  subq_0.c1 as c7
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id as c1
        from 
          students as ref_0
        where EXISTS (
          select  
              ref_1.student_id3 as c0, 
              5 as c1, 
              (select student_id4 from students3)
                 as c2
            from 
              students as ref_1
            where null &&
-- 224209374
 null)) as subq_0
    inner join (select  
          ref_2.ttt as c0, 
          ref_5.student_id4 as c1, 
          ref_5.xxxxxxxx as c2, 
          ref_2.xxxxxxxx as c3, 
          nullif(ref_5.student_id4,
            ref_5.student_id4) as c4, 
          ref_3.student_id2 as c5, 
          ref_4.xxxxxxxx as c6, 
          ref_2.xxxxxxxx as c7, 
          ref_3.student_id3 as c8, 
          ref_2.xxxxxxxx as c9, 
          ref_2.student_id4 as c10, 
          ref_3.student_id3 as c11, 
          ref_5.ttt as c12, 
          ref_4.xxxxxxxx as c13, 
          ref_2.ttt as c14, 
          ref_5.xxxxxxxx as c15, 
          10 as c16, 
          ref_3.student_id3 as c17, 
          ref_4.ttt as c18
        from 
          students3 as ref_2
            inner join students as ref_3
                left join students3 as ref_4
                on (ref_4.ttt is NULL)
              left join students3 as ref_5
              on (ref_3.student_id3 >=
-- 270013365
 ref_4.student_id4)
            on ((ref_2.ttt MOD
-- 684240090
 ref_2.xxxxxxxx) 
                and (ref_4.ttt is NULL))
        where ref_5.student_id4 *
-- 1913627760
 ref_5.xxxxxxxx) as subq_1
    on ((subq_1.c0 <>
-- 1071944800
 subq_1.c13) 
        or (subq_1.c3 is NULL))
where (subq_1.c8 %
-- 339617124
 VALUES
-- 695728965
(
      subq_1.c5)) 
  or (subq_1.c12 |
-- 1020234456
 subq_1.c7)