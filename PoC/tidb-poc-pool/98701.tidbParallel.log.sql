select  
  76 as c0, 
  case when ref_0.ttt >=
-- 114723506
 ref_0.ttt then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  ref_0.ttt as c4, 
  case when (subq_0.c0 !=
-- 1365180540
 subq_0.c0) 
      or (null |
-- 629593614
 subq_0.c0) then subq_0.c0 else subq_0.c0 end
     as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  ref_0.ttt as c8
from 
  students3 as ref_0
    right join (select  
          ref_2.student_id as c0
        from 
          students3 as ref_1
                left join students as ref_2
                on (EXISTS (
                    select  
                        (select xxxxxxxx from students3)
                           as c0
                      from 
                        students as ref_3
                      where (1<>1)))
              right join students3 as ref_4
              on (ref_1.ttt <>
-- 1967681095
 (select xxxxxxxx from students3)
                    )
            left join students3 as ref_5
            on (((1<>1)) 
                and (ref_5.ttt %
-- 1131176229
 ref_5.student_id4))
        where (1=1)) as subq_0
    on (subq_0.c0 is NULL)
where ref_0.xxxxxxxx XOR
-- 410228794
 VALUES
-- 1851329519
(
    ref_0.student_id4)