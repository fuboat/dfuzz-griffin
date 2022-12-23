select  
  case when (coalesce(null,
          (select ttt from students3)
            ) |
-- 1985433483
 subq_1.c1) 
      or (case when (1=1) then null else null end
           <>
-- 937370163
 null) then subq_1.c1 else subq_1.c1 end
     as c0, 
  subq_1.c0 as c1
from 
  (select  
        (select xxxxxxxx from students3)
           as c0, 
        subq_0.c11 as c1, 
        ref_2.student_id4 as c2, 
        subq_0.c8 as c3
      from 
        (select  
                ref_0.xxxxxxxx as c0, 
                ref_0.student_id4 as c1, 
                ref_0.xxxxxxxx as c2, 
                (select student_id3 from students)
                   as c3, 
                ref_0.ttt as c4, 
                ref_0.student_id4 as c5, 
                ref_0.ttt as c6, 
                ref_0.student_id4 as c7, 
                ref_0.xxxxxxxx as c8, 
                ref_0.xxxxxxxx as c9, 
                ref_0.ttt as c10, 
                ref_0.xxxxxxxx as c11, 
                ref_0.student_id4 as c12
              from 
                students3 as ref_0
              where ref_0.student_id4 %
-- 137806862
 null) as subq_0
          inner join students as ref_1
            right join students3 as ref_2
            on (ref_2.ttt *
-- 1713258270
 ref_1.student_id2)
          on (subq_0.c3 XOR
-- 1647149314
 ref_2.ttt)
      where EXISTS (
        select  
            ref_3.student_id4 as c0, 
            ref_1.student_id as c1, 
            ref_3.xxxxxxxx as c2, 
            subq_0.c11 as c3, 
            ref_2.xxxxxxxx as c4, 
            subq_0.c10 as c5, 
            ref_2.ttt as c6
          from 
            students3 as ref_3
          where (((ref_3.xxxxxxxx >=
-- 212251746
 subq_0.c6) 
                or ((((null MOD
-- 358532290
 (select xxxxxxxx from students3)
                          ) 
                      and (ref_1.student_id2 <=
-- 559412924
 ref_1.student_id3)) 
                    and ((select student_id4 from students3)
                         /
-- 1875335928
 subq_0.c11)) 
                  or (subq_0.c11 |
-- 1959343768
 subq_0.c8))) 
              or ((1=1))) 
            or (subq_0.c3 XOR
-- 1025533459
 subq_0.c3))) as subq_1
where case when nullif((select ttt from students3)
          ,
        case when (subq_1.c0 %
-- 1100661313
 subq_1.c3) 
            or (subq_1.c1 *
-- 1869470124
 subq_1.c2) then null else null end
          ) LIKE
-- 1543755629
 subq_1.c0 then VALUES
-- 1778818446
(
      subq_1.c2) else VALUES
-- 1778818446
(
      subq_1.c2) end
     |
-- 1985433483
 subq_1.c3