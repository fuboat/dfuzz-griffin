select  
  nullif(MAKEDATE
-- 1403997111
(
      subq_0.c14,
      subq_0.c7),
    subq_0.c12) as c0, 
  ref_4.student_id2 as c1, 
  ref_4.student_id as c2
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.student_id4 as c1, 
          ref_0.ttt as c2, 
          ref_0.xxxxxxxx as c3, 
          ref_0.student_id4 as c4, 
          ref_0.ttt as c5, 
          ref_0.student_id4 as c6, 
          ref_0.ttt as c7, 
          ref_0.student_id4 as c8, 
          ref_0.xxxxxxxx as c9, 
          ref_0.student_id4 as c10, 
          ref_0.xxxxxxxx as c11, 
          ref_0.student_id4 as c12, 
          (select student_id2 from students)
             as c13, 
          ref_0.xxxxxxxx as c14, 
          ref_0.student_id4 as c15, 
          ref_0.student_id4 as c16, 
          ref_0.xxxxxxxx as c17, 
          ref_0.student_id4 as c18
        from 
          students3 as ref_0
        where ref_0.ttt XOR
-- 241909610
 ref_0.student_id4) as subq_0
    inner join (select  
            ref_2.ttt as c0
          from 
            students3 as ref_1
              left join students3 as ref_2
              on ((1<>1))
          where (1<>1)) as subq_1
      right join (select  
              ref_3.student_id as c0
            from 
              students as ref_3
            where null >
-- 524688209
 null) as subq_2
        right join students as ref_4
        on (null <
-- 1909002904
 ref_4.student_id)
      on (case when ref_4.student_id2 MOD
-- 1407392292
 subq_1.c0 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             /
-- 1789366143
 ref_4.student_id)
    on (subq_1.c0 OR
-- 1748349614
 null)
where VALUES
-- 1001271361
(
    subq_0.c15) >=
-- 201690613
 subq_1.c0