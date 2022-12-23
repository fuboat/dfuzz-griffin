select  
  (select student_id2 from students)
     as c0, 
  (select student_id2 from students)
     as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5
from 
  (select  
        ref_1.student_id2 as c0
      from 
        students3 as ref_0
            right join students as ref_1
              right join students as ref_2
              on (ref_1.student_id3 <=
-- 1380189259
 (select xxxxxxxx from students3)
                    )
            on (((ref_0.xxxxxxxx MOD
-- 2146207858
 ref_0.xxxxxxxx) 
                  or (ref_2.student_id is NULL)) 
                and ((ref_0.student_id4 is not NULL) 
                  and (ref_0.student_id4 |
-- 933633334
 ref_0.xxxxxxxx)))
          left join students3 as ref_3
          on ((ref_3.ttt >=
-- 1646081003
 ref_3.ttt) 
              or (ref_0.ttt OR
-- 651025741
 ref_3.student_id4))
      where ref_2.student_id2 is NULL) as subq_0
where CHAR
-- 1678007256
(
    SIN
-- 1387862630
(
      subq_0.c0),
    (select ttt from students3)
      ) XOR
-- 1513292431
 COS
-- 148187814
(
    VALUES
-- 1522282093
(
      subq_0.c0))