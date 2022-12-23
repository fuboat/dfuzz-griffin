select  
  subq_1.c1 as c0, 
  ref_0.ttt as c1, 
  subq_1.c1 as c2
from 
  students3 as ref_0
    left join (select  
          subq_0.c0 as c0, 
          subq_0.c0 as c1
        from 
          (select  
                ref_1.student_id4 as c0
              from 
                students3 as ref_1
              where ((1<>1)) 
                and (ref_1.ttt AND
-- 702293998
 ref_1.student_id4)) as subq_0
        where case when (subq_0.c0 &&
-- 740624270
 (select ttt from students3)
                  ) 
              and ((subq_0.c0 >
-- 629311561
 (select xxxxxxxx from students3)
                    ) 
                or (EXISTS (
                  select  
                      subq_0.c0 as c0, 
                      17 as c1, 
                      subq_0.c0 as c2, 
                      ref_2.ttt as c3
                    from 
                      students3 as ref_2
                    where ((ref_2.xxxxxxxx >=
-- 33354431
 subq_0.c0) 
                        or (ref_2.ttt &
-- 382926806
 ref_2.ttt)) 
                      and ((1<>1))))) then null else null end
             >
-- 655833160
 (select ttt from students3)
            ) as subq_1
    on (ref_0.xxxxxxxx >=
-- 33354431
 subq_1.c1)
where VALUES
-- 1904611902
(
    ref_0.xxxxxxxx) MOD
-- 16486293
 subq_1.c1