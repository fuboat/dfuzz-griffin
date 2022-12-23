select  
  ref_6.student_id4 as c0, 
  subq_1.c6 as c1, 
  subq_0.c0 as c2, 
  ref_6.ttt as c3
from 
  (select  
          ref_0.student_id4 as c0
        from 
          students3 as ref_0
        where ref_0.ttt XOR
-- 1173404700
 ref_0.student_id4) as subq_0
    right join (select  
              ref_1.xxxxxxxx as c0, 
              ref_1.xxxxxxxx as c1, 
              ref_1.student_id4 as c2, 
              ref_1.xxxxxxxx as c3, 
              ref_1.ttt as c4, 
              ref_1.xxxxxxxx as c5, 
              ref_1.student_id4 as c6, 
              ref_1.ttt as c7
            from 
              students3 as ref_1
            where ref_1.student_id4 <
-- 670272225
 ref_1.xxxxxxxx) as subq_1
        right join (select  
              (select xxxxxxxx from students3)
                 as c0, 
              ref_2.ttt as c1, 
              ref_3.xxxxxxxx as c2
            from 
              students3 as ref_2
                  left join students3 as ref_3
                  on (ref_2.xxxxxxxx OR
-- 617983534
 ref_2.xxxxxxxx)
                right join students as ref_4
                  inner join students3 as ref_5
                  on ((1<>1))
                on (ref_3.xxxxxxxx <=
-- 976112927
 ref_5.xxxxxxxx)
            where (1<>1)) as subq_2
        on ((subq_1.c7 /
-- 770477853
 subq_1.c6) 
            and (subq_2.c0 <
-- 445810436
 subq_1.c6))
      left join students3 as ref_6
      on (subq_1.c2 LIKE
-- 1031625998
 subq_1.c5)
    on (((null LIKE
-- 1999701161
 subq_1.c5) 
          and (subq_1.c7 >=
-- 1697538877
 subq_1.c2)) 
        and ((((subq_1.c2 &
-- 1904800816
 subq_2.c0) 
              and ((1<>1))) 
            or ((subq_1.c4 >
-- 459860081
 subq_1.c5) 
              and (ref_6.xxxxxxxx =
-- 1340051498
 subq_1.c7))) 
          or (((ref_6.ttt &
-- 140921664
 subq_1.c4) 
              or (subq_1.c0 AND
-- 487609464
 subq_1.c2)) 
            or (ref_6.ttt LIKE
-- 1999701161
 subq_2.c0))))
where subq_1.c2 MOD
-- 1368676368
 case when VALUES
-- 336472033
(
        ref_6.xxxxxxxx) is NULL then case when ref_6.ttt is NULL then subq_2.c1 else subq_2.c1 end
       else case when ref_6.ttt is NULL then subq_2.c1 else subq_2.c1 end
       end
    