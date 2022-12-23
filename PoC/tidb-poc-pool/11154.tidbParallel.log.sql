select  
  (select ttt from students3)
     as c0, 
  subq_0.c5 as c1
from 
  (select  
        coalesce(ref_6.xxxxxxxx,
          ref_6.xxxxxxxx) as c0, 
        ref_4.student_id as c1, 
        ref_6.xxxxxxxx as c2, 
        ref_0.student_id3 as c3, 
        12 as c4, 
        ref_2.ttt as c5, 
        ref_1.student_id as c6
      from 
        students as ref_0
            left join students as ref_1
                  left join students3 as ref_2
                  on (27 is not NULL)
                inner join students3 as ref_3
                  inner join students as ref_4
                  on (ref_4.student_id AND
-- 1795519125
 ref_3.ttt)
                on (ref_4.student_id3 is NULL)
              inner join students3 as ref_5
              on (((1<>1)) 
                  or (ref_3.xxxxxxxx !=
-- 336465782
 ref_5.ttt))
            on (5 OR
-- 1314218593
 ref_3.ttt)
          inner join students3 as ref_6
            left join students3 as ref_7
            on (ref_6.xxxxxxxx !=
-- 2145174067
 ref_6.student_id4)
          on (ref_3.student_id4 is NULL)
      where ref_4.student_id2 *
-- 111537764
 VALUES
-- 782630773
(
          ref_5.xxxxxxxx)) as subq_0
where (1=1)