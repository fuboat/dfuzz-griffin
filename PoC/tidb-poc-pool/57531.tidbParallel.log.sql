select  
  ref_1.student_id2 as c0, 
  ref_7.xxxxxxxx as c1
from 
  students3 as ref_0
        inner join students as ref_1
          inner join students as ref_2
            left join students3 as ref_3
              inner join students3 as ref_4
              on ((1<>1))
            on (ref_4.student_id4 ^
-- 941883880
 ref_4.xxxxxxxx)
          on (EXISTS (
              select  
                  (select student_id4 from students3)
                     as c0, 
                  ref_3.student_id4 as c1, 
                  ref_2.student_id2 as c2, 
                  ref_5.student_id as c3, 
                  ref_2.student_id as c4, 
                  (select student_id3 from students)
                     as c5, 
                  ref_1.student_id3 as c6, 
                  ref_5.student_id as c7, 
                  ref_4.ttt as c8, 
                  (select student_id3 from students)
                     as c9, 
                  ref_5.student_id as c10, 
                  ref_4.xxxxxxxx as c11, 
                  (select xxxxxxxx from students3)
                     as c12, 
                  ref_4.xxxxxxxx as c13, 
                  ref_4.ttt as c14, 
                  ref_1.student_id3 as c15, 
                  ref_2.student_id3 as c16, 
                  ref_4.ttt as c17, 
                  ref_5.student_id3 as c18
                from 
                  students as ref_5
                where (ref_1.student_id is NULL) 
                  and (ref_4.xxxxxxxx ^
-- 1043376243
 ref_3.xxxxxxxx)))
        on ((1<>1))
      left join students as ref_6
      on (ref_0.student_id4 = ref_6.student_id )
    right join students3 as ref_7
          left join (select  
                ref_9.xxxxxxxx as c0
              from 
                students3 as ref_8
                  inner join students3 as ref_9
                  on ((select student_id from students)
                         <>
-- 1278547491
 ref_8.student_id4)
              where (1<>1)) as subq_0
          on (ref_7.student_id4 %
-- 2115393921
 ref_7.ttt)
        inner join (select  
              ref_10.student_id4 as c0, 
              ref_10.ttt as c1, 
              49 as c2, 
              ref_10.xxxxxxxx as c3, 
              ref_10.xxxxxxxx as c4, 
              ref_10.student_id4 as c5, 
              ref_10.xxxxxxxx as c6, 
              ref_10.ttt as c7, 
              ref_10.student_id4 as c8, 
              ref_10.xxxxxxxx as c9, 
              ref_10.ttt as c10, 
              ref_10.xxxxxxxx as c11, 
              ref_10.ttt as c12, 
              ref_10.ttt as c13, 
              ref_10.xxxxxxxx as c14, 
              ref_10.ttt as c15, 
              ref_10.student_id4 as c16, 
              ref_10.student_id4 as c17, 
              ref_10.student_id4 as c18, 
              ref_10.student_id4 as c19, 
              (select student_id from students)
                 as c20, 
              ref_10.student_id4 as c21
            from 
              students3 as ref_10
            where ref_10.ttt |
-- 2005944460
 ref_10.ttt) as subq_1
        on ((subq_1.c18 <=
-- 1230886687
 ref_7.ttt) 
            or (EXISTS (
              select  
                  ref_7.xxxxxxxx as c0, 
                  subq_1.c6 as c1
                from 
                  students3 as ref_11
                where ref_11.ttt is NULL)))
      right join (select  
            ref_12.ttt as c0, 
            ref_12.xxxxxxxx as c1, 
            ref_12.ttt as c2, 
            ref_12.ttt as c3, 
            ref_12.ttt as c4, 
            ref_12.xxxxxxxx as c5, 
            ref_12.student_id4 as c6
          from 
            students3 as ref_12
          where EXISTS (
            select  
                ref_12.ttt as c0, 
                ref_12.ttt as c1, 
                ref_12.xxxxxxxx as c2, 
                ref_13.student_id2 as c3, 
                ref_12.xxxxxxxx as c4, 
                ref_12.student_id4 as c5, 
                ref_12.xxxxxxxx as c6, 
                ref_12.xxxxxxxx as c7, 
                ref_12.ttt as c8
              from 
                students as ref_13
              where ref_12.xxxxxxxx |
-- 1148917313
 ref_13.student_id3)) as subq_2
      on ((1=1))
    on ((subq_1.c15 <
-- 880210192
 subq_0.c0) 
        and ((1=1)))
where (subq_1.c4 ^
-- 638610391
 VALUES
-- 546299808
(
      subq_1.c9)) 
  or (((ref_7.ttt >=
-- 370751884
 subq_2.c3) 
      or (ref_0.xxxxxxxx /
-- 1653567869
 ref_2.student_id)) 
    or ((1=1)))