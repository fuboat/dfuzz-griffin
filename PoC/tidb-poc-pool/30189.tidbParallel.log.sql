select  
  subq_0.c8 as c0, 
  subq_0.c0 as c1, 
  subq_0.c8 as c2
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        62 as c1, 
        ref_4.ttt as c2, 
        ref_3.xxxxxxxx as c3, 
        ref_0.student_id4 as c4, 
        ref_1.ttt as c5, 
        ref_1.student_id4 as c6, 
        ref_0.xxxxxxxx as c7, 
        ref_3.student_id4 as c8, 
        84 as c9
      from 
        students3 as ref_0
            right join students3 as ref_1
            on (ref_0.xxxxxxxx = ref_1.xxxxxxxx )
          inner join students3 as ref_2
              inner join students3 as ref_3
              on ((1<>1))
            inner join students3 as ref_4
              inner join students3 as ref_5
                inner join students3 as ref_6
                on (((1<>1)) 
                    or ((1<>1)))
              on ((1<>1))
            on ((ref_5.xxxxxxxx LIKE
-- 1433102829
 ref_4.xxxxxxxx) 
                and ((ref_3.ttt !=
-- 596516649
 ref_2.xxxxxxxx) 
                  or (ref_3.ttt MOD
-- 1900553541
 ref_2.ttt)))
          on (ref_2.ttt LIKE
-- 669908538
 ref_3.ttt)
      where ((1<>1)) 
        or (ref_3.xxxxxxxx &&
-- 1703964683
 ref_1.xxxxxxxx)) as subq_0
where subq_0.c2 ^
-- 1026413173
 VALUES
-- 1942739003
(
    subq_0.c3)