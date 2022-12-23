select  
  subq_1.c1 as c0, 
  ref_4.ttt as c1, 
  ref_5.student_id2 as c2
from 
  (select  
          subq_0.c3 as c0, 
          subq_0.c5 as c1, 
          subq_0.c4 as c2
        from 
          (select  
                ref_0.student_id4 as c0, 
                ref_0.xxxxxxxx as c1, 
                ref_0.xxxxxxxx as c2, 
                ref_0.ttt as c3, 
                ref_0.ttt as c4, 
                ref_0.xxxxxxxx as c5, 
                ref_0.xxxxxxxx as c6
              from 
                students3 as ref_0
              where ref_0.student_id4 is NULL) as subq_0
        where (1<>1)) as subq_1
    left join students as ref_1
      inner join students as ref_2
          inner join students as ref_3
          on ((ref_3.student_id <
-- 6939507
 (select xxxxxxxx from students3)
                  ) 
              and ((1=1)))
        left join students3 as ref_4
          inner join students as ref_5
          on (ref_4.ttt &&
-- 959997301
 ref_5.student_id2)
        on ((1=1))
      on (((1=1)) 
          and (ref_4.xxxxxxxx &
-- 1036140795
 ref_5.student_id2))
    on (ref_3.student_id is NULL)
where (ref_4.xxxxxxxx <>
-- 1823089412
 ref_4.ttt) 
  or (VALUES
-- 332682669
(
      ref_4.xxxxxxxx) ||
-- 1747844822
 ref_4.ttt)