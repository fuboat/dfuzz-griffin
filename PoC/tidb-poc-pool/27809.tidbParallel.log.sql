select  
  ref_1.student_id as c0
from 
  (select  
          76 as c0, 
          subq_0.c0 as c1
        from 
          (select  
                ref_0.student_id3 as c0, 
                ref_0.student_id2 as c1, 
                ref_0.student_id2 as c2, 
                ref_0.student_id as c3, 
                ref_0.student_id as c4
              from 
                students as ref_0
              where null >
-- 452867621
 (select xxxxxxxx from students3)
                  ) as subq_0
        where (subq_0.c4 is NULL) 
          and ((1<>1))) as subq_1
    left join students as ref_1
    on ((select xxxxxxxx from students3)
           >=
-- 212251746
 (select xxxxxxxx from students3)
          )
where (((nullif((select ttt from students3)
            ,
          null) %
-- 1125898167
 null) 
      and ((select xxxxxxxx from students3)
           <=
-- 1273911899
 ref_1.student_id)) 
    or (coalesce((select ttt from students3)
          ,
        JSON_TYPE
-- 2138704485
(
          null)) &
-- 1141616124
 VALUES
-- 6555366
(
        subq_1.c1))) 
  or (ref_1.student_id2 *
-- 1760243555
 case when (1<>1) then COLLATION
-- 418646579
(
        subq_1.c0) else COLLATION
-- 418646579
(
        subq_1.c0) end
      )