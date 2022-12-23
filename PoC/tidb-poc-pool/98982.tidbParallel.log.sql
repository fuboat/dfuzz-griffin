select  
  subq_0.c1 as c0, 
  ref_2.student_id4 as c1, 
  subq_1.c0 as c2, 
  ref_2.ttt as c3, 
  subq_1.c2 as c4, 
  subq_1.c3 as c5, 
  subq_1.c0 as c6
from 
  (select  
            ref_0.xxxxxxxx as c0, 
            ref_1.student_id3 as c1, 
            ref_0.student_id4 as c2, 
            ref_1.student_id2 as c3, 
            ref_0.ttt as c4, 
            ref_1.student_id as c5, 
            ref_0.xxxxxxxx as c6
          from 
            students3 as ref_0
              right join students as ref_1
              on (ref_0.ttt MOD
-- 1211172771
 ref_0.ttt)
          where (ref_0.student_id4 XOR
-- 278291761
 ref_0.ttt) 
            and (ref_1.student_id3 is NULL)) as subq_0
      left join students3 as ref_2
      on ((1<>1))
    inner join (select  
          ref_3.ttt as c0, 
          ref_3.xxxxxxxx as c1, 
          ref_3.xxxxxxxx as c2, 
          74 as c3
        from 
          students3 as ref_3
        where (1<>1)) as subq_1
    on (((1<>1)) 
        or (subq_0.c6 XOR
-- 957793558
 subq_0.c6))
where nullif(VALUES
-- 777444843
(
      subq_1.c0),
    subq_0.c6) <>
-- 1300127553
 case when subq_1.c0 AND
-- 162336853
 null then case when subq_1.c0 <=
-- 241492420
 subq_0.c0 then subq_1.c1 else subq_1.c1 end
       else case when subq_1.c0 <=
-- 241492420
 subq_0.c0 then subq_1.c1 else subq_1.c1 end
       end
    