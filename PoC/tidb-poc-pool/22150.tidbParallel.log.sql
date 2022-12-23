select  
  subq_1.c2 as c0, 
  ref_4.student_id3 as c1, 
  subq_0.c1 as c2, 
  ref_1.student_id2 as c3, 
  ref_1.student_id as c4, 
  subq_0.c20 as c5, 
  EXP
-- 1460654187
(
    subq_0.c20) as c6
from 
  (select  
            ref_0.ttt as c0, 
            ref_0.student_id4 as c1, 
            ref_0.ttt as c2, 
            ref_0.xxxxxxxx as c3, 
            ref_0.xxxxxxxx as c4, 
            (select student_id2 from students)
               as c5, 
            ref_0.xxxxxxxx as c6, 
            ref_0.xxxxxxxx as c7, 
            ref_0.student_id4 as c8, 
            ref_0.xxxxxxxx as c9, 
            ref_0.ttt as c10, 
            (select student_id4 from students3)
               as c11, 
            ref_0.student_id4 as c12, 
            ref_0.student_id4 as c13, 
            ref_0.student_id4 as c14, 
            ref_0.xxxxxxxx as c15, 
            ref_0.xxxxxxxx as c16, 
            ref_0.student_id4 as c17, 
            ref_0.ttt as c18, 
            ref_0.student_id4 as c19, 
            ref_0.ttt as c20, 
            ref_0.ttt as c21, 
            ref_0.student_id4 as c22
          from 
            students3 as ref_0
          where ref_0.ttt LIKE
-- 1186090428
 ref_0.ttt) as subq_0
      inner join students as ref_1
      on (((ref_1.student_id2 <
-- 243268139
 subq_0.c11) 
            or ((1<>1))) 
          and (ref_1.student_id is not NULL))
    inner join students3 as ref_2
          right join students3 as ref_3
            inner join students as ref_4
            on (ref_3.ttt >=
-- 982936784
 null)
          on (((1<>1)) 
              or ((ref_2.xxxxxxxx |
-- 488663950
 ref_2.xxxxxxxx) 
                and (((ref_3.ttt is not NULL) 
                    or ((1=1))) 
                  or ((ref_3.student_id4 <
-- 968338082
 ref_2.xxxxxxxx) 
                    or (ref_2.ttt &
-- 84353895
 ref_3.ttt)))))
        left join students as ref_5
        on (ref_2.ttt !=
-- 1804289383
 ref_3.ttt)
      right join (select  
            ref_6.ttt as c0, 
            ref_7.xxxxxxxx as c1, 
            25 as c2
          from 
            students3 as ref_6
              inner join students3 as ref_7
              on (ref_6.ttt OR
-- 1297893529
 ref_7.student_id4)
          where (1=1)) as subq_1
      on (subq_1.c2 XOR
-- 1353436873
 subq_1.c2)
    on (ref_3.ttt ||
-- 845563291
 VALUES
-- 588965557
(
          subq_0.c22))
where (ref_1.student_id &&
-- 2007905771
 subq_0.c16) 
  and (7 is not NULL)