select  
  ref_3.student_id2 as c0, 
  ref_1.student_id4 as c1, 
  LOCATE
-- 1280931765
(
    ref_2.student_id3,
    ref_3.student_id3) as c2, 
  ref_5.student_id2 as c3, 
  subq_1.c1 as c4, 
  subq_0.c10 as c5, 
  ref_5.student_id as c6, 
  subq_1.c1 as c7, 
  ref_5.student_id2 as c8, 
  ref_1.xxxxxxxx as c9, 
  ref_4.ttt as c10
from 
  (select  
            ref_0.xxxxxxxx as c0, 
            ref_0.ttt as c1, 
            ref_0.ttt as c2, 
            ref_0.student_id4 as c3, 
            (select xxxxxxxx from students3)
               as c4, 
            ref_0.xxxxxxxx as c5, 
            ref_0.xxxxxxxx as c6, 
            (select ttt from students3)
               as c7, 
            (select student_id3 from students)
               as c8, 
            ref_0.ttt as c9, 
            ref_0.xxxxxxxx as c10, 
            ref_0.xxxxxxxx as c11, 
            ref_0.xxxxxxxx as c12, 
            ref_0.xxxxxxxx as c13, 
            ref_0.xxxxxxxx as c14, 
            (select student_id4 from students3)
               as c15, 
            ref_0.xxxxxxxx as c16, 
            ref_0.xxxxxxxx as c17, 
            ref_0.student_id4 as c18, 
            ref_0.xxxxxxxx as c19, 
            ref_0.xxxxxxxx as c20, 
            ref_0.xxxxxxxx as c21, 
            ref_0.xxxxxxxx as c22, 
            ref_0.student_id4 as c23
          from 
            students3 as ref_0
          where (select student_id2 from students)
               is not NULL) as subq_0
      left join students3 as ref_1
        inner join students as ref_2
          left join students as ref_3
          on (ref_3.student_id is NULL)
        on (ref_1.ttt |
-- 1388391521
 ref_1.ttt)
      on ((ref_1.ttt is not NULL) 
          or (ref_1.ttt <>
-- 7684930
 ref_3.student_id2))
    inner join students3 as ref_4
      inner join students as ref_5
              left join students3 as ref_6
              on (ref_5.student_id is not NULL)
            inner join students3 as ref_7
            on (ref_7.xxxxxxxx MOD
-- 410409117
 ref_6.ttt)
          inner join students as ref_8
          on ((ref_7.student_id4 <>
-- 1662739668
 ref_5.student_id) 
              and (ref_6.xxxxxxxx >=
-- 1309383303
 ref_6.xxxxxxxx))
        right join (select  
              ref_9.student_id4 as c0, 
              ref_9.ttt as c1, 
              ref_9.student_id4 as c2
            from 
              students3 as ref_9
            where ref_9.student_id4 is not NULL) as subq_1
        on ((ref_6.student_id4 XOR
-- 1232056856
 ref_8.student_id) 
            or (((ref_7.student_id4 is not NULL) 
                or ((ref_7.ttt &
-- 610515434
 ref_6.xxxxxxxx) 
                  and (ref_8.student_id LIKE
-- 1974806403
 ref_7.ttt))) 
              or ((1=1))))
      on (ref_6.xxxxxxxx is NULL)
    on (case when ref_7.student_id4 LIKE
-- 1498617647
 ref_4.student_id4 then ref_6.xxxxxxxx else ref_6.xxxxxxxx end
           *
-- 990892921
 subq_0.c7)
where VALUES
-- 782091583
(
    subq_0.c1) <
-- 165344818
 ref_3.student_id