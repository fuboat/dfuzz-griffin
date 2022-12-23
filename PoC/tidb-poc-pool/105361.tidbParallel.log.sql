select  
  ref_1.student_id3 as c0
from 
  (select  
          subq_0.c3 as c0, 
          subq_0.c4 as c1, 
          (select student_id from students)
             as c2, 
          subq_0.c3 as c3, 
          subq_0.c1 as c4, 
          50 as c5, 
          (select student_id3 from students)
             as c6, 
          subq_0.c2 as c7, 
          subq_0.c2 as c8, 
          subq_0.c1 as c9, 
          subq_0.c4 as c10, 
          subq_0.c4 as c11, 
          subq_0.c1 as c12, 
          subq_0.c4 as c13, 
          subq_0.c3 as c14, 
          21 as c15, 
          subq_0.c4 as c16
        from 
          (select  
                ref_0.xxxxxxxx as c0, 
                ref_0.xxxxxxxx as c1, 
                ref_0.student_id4 as c2, 
                ref_0.student_id4 as c3, 
                ref_0.student_id4 as c4
              from 
                students3 as ref_0
              where (1<>1)) as subq_0
        where case when subq_0.c4 is not NULL then subq_0.c1 else subq_0.c1 end
             /
-- 352118606
 subq_0.c0) as subq_1
    right join students as ref_1
    on ((subq_1.c14 is not NULL) 
        and (subq_1.c4 MOD
-- 2004504234
 subq_1.c15))
where (subq_1.c3 LIKE
-- 1498617647
 null) 
  or ((null *
-- 352406219
 coalesce((select ttt from students3)
          ,
        (select ttt from students3)
          )) 
    or (coalesce(VALUES
-- 1258718810
(
          subq_1.c5),
        case when ((1<>1)) 
            or ((1<>1)) then (select ttt from students3)
             else (select ttt from students3)
             end
          ) ^
-- 394633074
 case when subq_1.c4 &
-- 1956297539
 case when null MOD
-- 12260289
 (select ttt from students3)
                 then subq_1.c9 else subq_1.c9 end
             then subq_1.c4 else subq_1.c4 end
        ))