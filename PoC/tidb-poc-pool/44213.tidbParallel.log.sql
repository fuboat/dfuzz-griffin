select  
  concat
-- 124688519
(
    subq_0.c0,
    (select ttt from students3)
      ) as c0, 
  subq_0.c3 as c1, 
  subq_0.c5 as c2, 
  subq_0.c6 as c3, 
  subq_0.c1 as c4, 
  subq_0.c4 as c5, 
  subq_0.c0 as c6, 
  (select student_id from students)
     as c7, 
  subq_0.c6 as c8, 
  subq_0.c0 as c9, 
  RIGHT
-- 1101987953
(
    subq_0.c0,
    subq_0.c6) as c10, 
  (select student_id3 from students)
     as c11, 
  nullif(subq_0.c0,
    ADDTIME
-- 968051584
(
      subq_0.c0,
      subq_0.c3)) as c12
from 
  (select  
        ref_0.ttt as c0, 
        ref_4.student_id4 as c1, 
        (select student_id4 from students3)
           as c2, 
        ref_7.student_id as c3, 
        ref_7.student_id3 as c4, 
        ref_0.student_id4 as c5, 
        ref_0.xxxxxxxx as c6
      from 
        students3 as ref_0
            inner join students as ref_1
              right join students3 as ref_2
                inner join students as ref_3
                on (ref_2.xxxxxxxx >
-- 174542394
 (select student_id from students)
                      )
              on (ref_2.xxxxxxxx <
-- 354092234
 ref_2.ttt)
            on (ref_2.ttt <=
-- 1158366445
 ref_2.ttt)
          right join students3 as ref_4
              right join students as ref_5
                  right join students3 as ref_6
                  on (ref_6.xxxxxxxx *
-- 770477853
 ref_6.ttt)
                inner join students as ref_7
                  right join students3 as ref_8
                  on (ref_8.student_id4 is NULL)
                on (((1<>1)) 
                    or (ref_7.student_id2 *
-- 556202568
 ref_6.xxxxxxxx))
              on (ref_5.student_id3 is NULL)
            inner join students as ref_9
            on (ref_8.xxxxxxxx is NULL)
          on (((ref_1.student_id3 ||
-- 718560540
 ref_2.ttt) 
                or (ref_0.xxxxxxxx !=
-- 1481163338
 ref_9.student_id3)) 
              or (ref_8.xxxxxxxx ||
-- 710214393
 ref_6.student_id4))
      where (1=1)) as subq_0
where VALUES
-- 2144658322
(
    subq_0.c0) *
-- 1952822940
 subq_0.c0