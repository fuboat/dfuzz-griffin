select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  (select student_id3 from students)
     as c2
from 
  (select  
        ref_1.ttt as c0, 
        ref_2.student_id4 as c1
      from 
        students3 as ref_0
          right join students3 as ref_1
              inner join students3 as ref_2
                  right join students3 as ref_3
                  on (ref_3.student_id4 MOD
-- 161088276
 22)
                inner join students3 as ref_4
                on (EXISTS (
                    select  
                        ref_3.student_id4 as c0, 
                        ref_3.ttt as c1, 
                        ref_4.xxxxxxxx as c2, 
                        ref_5.ttt as c3, 
                        ref_2.ttt as c4
                      from 
                        students3 as ref_5
                      where ref_5.ttt LIKE
-- 1643088474
 ref_5.xxxxxxxx))
              on (ref_2.xxxxxxxx |
-- 921677093
 ref_1.ttt)
            left join students3 as ref_6
            on (ref_2.xxxxxxxx &&
-- 297569780
 ref_6.student_id4)
          on ((1<>1))
      where ref_1.ttt OR
-- 1241691092
 ref_3.xxxxxxxx) as subq_0
where subq_0.c1 /
-- 928046758
 VALUES
-- 1430378385
(
    subq_0.c0)