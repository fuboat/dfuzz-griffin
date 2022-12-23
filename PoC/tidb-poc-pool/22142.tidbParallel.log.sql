select  
  ref_0.student_id4 as c0
from 
  students3 as ref_0
            inner join students3 as ref_1
            on (ref_0.ttt OR
-- 1788014412
 ref_1.xxxxxxxx)
          inner join (select  
                ref_2.xxxxxxxx as c0, 
                ref_2.xxxxxxxx as c1, 
                ref_2.student_id4 as c2, 
                ref_2.xxxxxxxx as c3
              from 
                students3 as ref_2
              where ref_2.ttt |
-- 395279207
 ref_2.xxxxxxxx) as subq_0
          on (((ref_0.xxxxxxxx &&
-- 1255179497
 ref_1.ttt) 
                and (72 is NULL)) 
              or (ref_1.ttt XOR
-- 941804289
 ref_0.student_id4))
        inner join students as ref_3
            left join students3 as ref_4
            on ((1<>1))
          inner join students3 as ref_5
            left join students3 as ref_6
              inner join students3 as ref_7
              on (ref_7.ttt ||
-- 1502781486
 ref_7.xxxxxxxx)
            on (ref_6.student_id4 |
-- 991810563
 ref_7.xxxxxxxx)
          on (((1<>1)) 
              and (ref_7.student_id4 XOR
-- 470591100
 ref_7.ttt))
        on ((1<>1))
      left join (select  
            ref_8.student_id3 as c0, 
            ref_9.student_id2 as c1, 
            ref_8.student_id as c2, 
            ref_8.student_id as c3, 
            ref_9.student_id2 as c4, 
            ref_9.student_id3 as c5, 
            ref_8.student_id2 as c6, 
            ref_9.student_id as c7, 
            ref_8.student_id3 as c8, 
            ref_9.student_id2 as c9, 
            ref_9.student_id3 as c10, 
            ref_8.student_id2 as c11, 
            ref_8.student_id2 as c12, 
            (select student_id4 from students3)
               as c13, 
            ref_8.student_id3 as c14, 
            ref_8.student_id2 as c15, 
            ref_9.student_id2 as c16, 
            ref_9.student_id3 as c17, 
            ref_9.student_id3 as c18, 
            ref_9.student_id2 as c19, 
            ref_8.student_id3 as c20, 
            ref_8.student_id as c21, 
            ref_8.student_id as c22, 
            ref_8.student_id3 as c23
          from 
            students as ref_8
              left join students as ref_9
              on ((1=1))
          where (select ttt from students3)
               >
-- 524688209
 ref_9.student_id2) as subq_1
      on (ref_5.student_id4 = subq_1.c0 )
    right join (select  
            ref_10.student_id2 as c0, 
            ref_10.student_id as c1, 
            65 as c2, 
            ref_10.student_id3 as c3, 
            ref_10.student_id3 as c4
          from 
            students as ref_10
          where (select xxxxxxxx from students3)
               >
-- 452867621
 null) as subq_2
      inner join students as ref_11
        right join students3 as ref_12
        on ((1<>1))
      on ((ref_12.ttt &
-- 939819582
 ref_12.ttt) 
          and (ref_12.ttt &&
-- 1194953865
 ref_12.xxxxxxxx))
    on ((select xxxxxxxx from students3)
           =
-- 1896306640
 ref_1.xxxxxxxx)
where VALUES
-- 1778818446
(
    ref_3.student_id2) %
-- 412776091
 ref_12.student_id4