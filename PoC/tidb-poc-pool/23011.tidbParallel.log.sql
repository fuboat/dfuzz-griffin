select  
  coalesce(subq_0.c1,
    subq_1.c3) as c0
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.student_id4 as c3
        from 
          students3 as ref_0
        where (((select xxxxxxxx from students3)
                 &&
-- 291660503
 ref_0.student_id4) 
            and (ref_0.xxxxxxxx =
-- 647336451
 ref_0.xxxxxxxx)) 
          and (EXISTS (
            select  
                ref_0.ttt as c0, 
                ref_1.student_id2 as c1, 
                ref_1.student_id2 as c2
              from 
                students as ref_1
              where ref_0.xxxxxxxx AND
-- 1587504579
 ref_0.ttt))) as subq_0
    right join students3 as ref_2
        inner join students3 as ref_3
        on (ref_3.student_id4 /
-- 297265269
 ref_2.student_id4)
      left join (select  
                ref_4.ttt as c0, 
                ref_4.xxxxxxxx as c1, 
                ref_4.ttt as c2, 
                ref_4.xxxxxxxx as c3, 
                ref_4.ttt as c4, 
                ref_4.ttt as c5, 
                ref_4.ttt as c6, 
                ref_4.ttt as c7, 
                9 as c8, 
                ref_4.student_id4 as c9
              from 
                students3 as ref_4
              where (ref_4.xxxxxxxx |
-- 893764120
 ref_4.student_id4) 
                and ((1<>1))) as subq_1
          right join students3 as ref_5
            inner join students as ref_6
            on (ref_5.ttt ||
-- 2103995154
 ref_5.ttt)
          on (subq_1.c5 = ref_5.ttt )
        inner join students3 as ref_7
        on ((select student_id4 from students3)
               is not NULL)
      on (ref_3.student_id4 >=
-- 1117248527
 subq_1.c1)
    on (ref_6.student_id3 is not NULL)
where case when VALUES
-- 1175376493
(
        subq_0.c3) is NULL then subq_1.c6 else subq_1.c6 end
     =
-- 55339813
 subq_1.c7