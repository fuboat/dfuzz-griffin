select  
  (select xxxxxxxx from students3)
     as c0
from 
  (select  
          ref_1.xxxxxxxx as c0, 
          ref_2.student_id4 as c1, 
          ref_0.xxxxxxxx as c2
        from 
          students3 as ref_0
              left join students3 as ref_1
                left join students3 as ref_2
                on (ref_1.ttt ^
-- 499684410
 ref_2.student_id4)
              on (ref_2.xxxxxxxx MOD
-- 1273707662
 ref_0.student_id4)
            inner join students as ref_3
            on (((ref_1.ttt OR
-- 1863519112
 ref_2.ttt) 
                  and (((1=1)) 
                    and (ref_0.ttt OR
-- 1863519112
 ref_1.ttt))) 
                and ((1<>1)))
        where (EXISTS (
            select  
                ref_4.student_id2 as c0, 
                ref_0.xxxxxxxx as c1
              from 
                students as ref_4
              where (1<>1))) 
          or (((ref_2.student_id4 is not NULL) 
              and (ref_0.ttt MOD
-- 985119375
 ref_0.ttt)) 
            and (null ^
-- 499684410
 ref_1.student_id4))) as subq_0
    right join students3 as ref_5
    on (24 /
-- 629248671
 ref_5.xxxxxxxx)
where (subq_0.c1 |
-- 1202304040
 7) 
  or (ATAN
-- 612766056
(
      subq_0.c1,
      ref_5.ttt) XOR
-- 766531234
 VALUES
-- 1650184072
(
      ref_5.ttt))