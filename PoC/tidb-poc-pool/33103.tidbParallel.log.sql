select  
  subq_1.c0 as c0, 
  subq_1.c1 as c1, 
  subq_1.c0 as c2, 
  subq_1.c0 as c3, 
  subq_1.c1 as c4, 
  subq_1.c2 as c5
from 
  (select  
        subq_0.c3 as c0, 
        (select ttt from students3)
           as c1, 
        subq_0.c1 as c2
      from 
        students3 as ref_0
            left join students as ref_1
            on ((1=1))
          inner join (select  
                ref_2.xxxxxxxx as c0, 
                87 as c1, 
                ref_2.xxxxxxxx as c2, 
                ref_2.xxxxxxxx as c3
              from 
                students3 as ref_2
              where ref_2.ttt %
-- 628175011
 ref_2.student_id4) as subq_0
          on (ref_0.ttt is not NULL)
      where subq_0.c0 >
-- 11614769
 VALUES
-- 298662559
(
          ref_0.ttt)) as subq_1
where EXISTS (
  select  
      ref_5.student_id2 as c0, 
      ref_6.ttt as c1, 
      case when ref_6.ttt >=
-- 282828202
 ref_8.xxxxxxxx then ref_6.xxxxxxxx else ref_6.xxxxxxxx end
         as c2, 
      ref_4.student_id3 as c3, 
      ref_3.student_id3 as c4
    from 
      students as ref_3
              right join students as ref_4
                inner join students as ref_5
                on ((1<>1))
              on ((subq_1.c1 &
-- 1585990364
 subq_1.c0) 
                  or (ref_4.student_id !=
-- 1025202362
 subq_1.c1))
            inner join students3 as ref_6
            on ((subq_1.c1 LIKE
-- 1395132002
 ref_4.student_id3) 
                or (subq_1.c1 !=
-- 1957747793
 ref_4.student_id3))
          inner join students as ref_7
          on ((select student_id4 from students3)
                 =
-- 1335939811
 ref_4.student_id)
        inner join students3 as ref_8
        on (ref_6.ttt *
-- 112805732
 ref_5.student_id2)
    where (ref_8.ttt LIKE
-- 1395132002
 35) 
      or (INSTR
-- 419481884
(
          ref_6.ttt,
          (select ttt from students3)
            ) >=
-- 282828202
 ref_8.xxxxxxxx))