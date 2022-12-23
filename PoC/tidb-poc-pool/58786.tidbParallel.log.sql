select  
  subq_1.c18 as c0, 
  ref_2.ttt as c1, 
  ref_8.student_id as c2, 
  ref_2.ttt as c3, 
  YEARWEEK
-- 854047329
(
    subq_2.c2,
    ref_10.student_id4) as c4
from 
  (select  
              ref_0.ttt as c0, 
              ref_0.ttt as c1, 
              ref_0.student_id4 as c2
            from 
              students3 as ref_0
            where ref_0.xxxxxxxx is NULL) as subq_0
        inner join students3 as ref_1
          left join students3 as ref_2
          on (ref_2.student_id4 &&
-- 660260756
 (select ttt from students3)
                )
        on (subq_0.c2 LIKE
-- 1186090428
 subq_0.c2)
      inner join (select  
            ref_6.xxxxxxxx as c0, 
            ref_4.ttt as c1, 
            ref_3.student_id2 as c2, 
            ref_3.student_id2 as c3, 
            ref_3.student_id2 as c4, 
            ref_3.student_id2 as c5, 
            ref_5.student_id4 as c6, 
            ref_5.student_id4 as c7, 
            ref_4.ttt as c8, 
            ref_4.student_id4 as c9, 
            ref_5.ttt as c10, 
            ref_3.student_id2 as c11, 
            ref_6.ttt as c12, 
            ref_3.student_id3 as c13, 
            ref_6.student_id4 as c14, 
            ref_4.student_id4 as c15, 
            ref_5.xxxxxxxx as c16, 
            ref_5.student_id4 as c17, 
            ref_5.ttt as c18, 
            ref_6.student_id4 as c19
          from 
            students as ref_3
                right join students3 as ref_4
                  inner join students3 as ref_5
                  on (((1=1)) 
                      or (ref_4.xxxxxxxx >
-- 700108581
 ref_4.student_id4))
                on (ref_3.student_id3 = ref_4.student_id4 )
              right join students3 as ref_6
              on ((ref_6.ttt is not NULL) 
                  and ((1<>1)))
          where ref_4.xxxxxxxx is NULL) as subq_1
      on (subq_1.c18 *
-- 327254586
 subq_1.c8)
    left join (select  
            ref_7.student_id3 as c0, 
            ref_7.student_id2 as c1, 
            (select ttt from students3)
               as c2
          from 
            students as ref_7
          where ref_7.student_id3 is not NULL) as subq_2
      right join students as ref_8
        inner join students as ref_9
          inner join students3 as ref_10
            inner join students as ref_11
            on (ref_10.xxxxxxxx is NULL)
          on (ref_9.student_id2 = ref_10.student_id4 )
        on (ref_11.student_id >
-- 1253207672
 ref_10.ttt)
      on (ref_10.ttt OR
-- 2004504234
 ref_10.ttt)
    on (subq_1.c17 is not NULL)
where VALUES
-- 761267672
(
    ref_9.student_id) <>
-- 407487131
 subq_1.c16