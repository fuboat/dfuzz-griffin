select  
  subq_1.c1 as c0, 
  (select student_id from students)
     as c1, 
  subq_0.c8 as c2, 
  subq_0.c0 as c3
from 
  (select  
          ref_1.student_id as c0, 
          ref_1.student_id2 as c1, 
          ref_1.student_id as c2, 
          ref_2.ttt as c3, 
          ref_2.ttt as c4, 
          (select xxxxxxxx from students3)
             as c5, 
          ref_2.xxxxxxxx as c6, 
          ref_0.student_id3 as c7, 
          ref_0.student_id2 as c8, 
          ref_2.student_id4 as c9
        from 
          students as ref_0
              right join students as ref_1
              on ((select ttt from students3)
                     LIKE
-- 2012444768
 (select xxxxxxxx from students3)
                    )
            left join students3 as ref_2
            on (ref_0.student_id3 = ref_2.student_id4 )
        where (select ttt from students3)
             |
-- 314219929
 ref_2.xxxxxxxx) as subq_0
    inner join (select  
          ref_3.student_id3 as c0, 
          ref_4.student_id4 as c1, 
          ref_3.student_id as c2, 
          ref_3.student_id as c3, 
          ref_4.student_id4 as c4
        from 
          students as ref_3
            left join students3 as ref_4
            on ((1=1))
        where null <>
-- 1706928570
 ref_3.student_id3) as subq_1
    on ((subq_0.c1 <=
-- 655296118
 subq_0.c6) 
        or (subq_1.c0 is NULL))
where (subq_0.c3 >=
-- 737874330
 (select student_id from students)
      ) 
  and (subq_1.c4 MOD
-- 643212957
 VALUES
-- 799400810
(
      subq_1.c1))