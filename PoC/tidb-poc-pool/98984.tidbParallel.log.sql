select  
  case when subq_0.c0 *
-- 1692812949
 58 then subq_0.c9 else subq_0.c9 end
     as c0, 
  ref_3.student_id4 as c1, 
  ref_3.xxxxxxxx as c2, 
  ref_1.student_id2 as c3, 
  ref_2.student_id3 as c4, 
  ref_2.student_id2 as c5
from 
  students3 as ref_0
    left join students as ref_1
      inner join students as ref_2
        right join students3 as ref_3
          inner join (select  
                ref_4.xxxxxxxx as c0, 
                ref_4.ttt as c1, 
                ref_4.xxxxxxxx as c2, 
                (select xxxxxxxx from students3)
                   as c3, 
                ref_4.ttt as c4, 
                ref_4.ttt as c5, 
                ref_4.ttt as c6, 
                ref_4.ttt as c7, 
                ref_4.xxxxxxxx as c8, 
                ref_4.student_id4 as c9
              from 
                students3 as ref_4
              where (select ttt from students3)
                   |
-- 1004012459
 ref_4.ttt) as subq_0
          on (subq_0.c8 /
-- 1991516270
 subq_0.c1)
        on (subq_0.c1 AND
-- 418775270
 ref_2.student_id2)
      on (ref_1.student_id2 = ref_3.student_id4 )
    on ((1=1))
where case when subq_0.c9 /
-- 1746719224
 ref_0.ttt then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
     >=
-- 953483303
 VALUES
-- 879093152
(
    subq_0.c3)