select  
  subq_1.c3 as c0, 
  subq_1.c10 as c1, 
  subq_1.c8 as c2
from 
  (select  
        4 as c0, 
        subq_0.c1 as c1, 
        (select student_id4 from students3)
           as c2, 
        subq_0.c2 as c3, 
        subq_0.c2 as c4, 
        subq_0.c1 as c5, 
        subq_0.c2 as c6, 
        case when (((1<>1)) 
              or (null <=
-- 338262215
 (select ttt from students3)
                  )) 
            or ((1=1)) then subq_0.c0 else subq_0.c0 end
           as c7, 
        subq_0.c2 as c8, 
        subq_0.c0 as c9, 
        subq_0.c2 as c10, 
        subq_0.c2 as c11, 
        subq_0.c2 as c12, 
        subq_0.c2 as c13, 
        subq_0.c2 as c14, 
        case when EXISTS (
            select  
                ref_1.xxxxxxxx as c0, 
                (select xxxxxxxx from students3)
                   as c1, 
                subq_0.c0 as c2, 
                ref_1.student_id4 as c3
              from 
                students3 as ref_1
              where (ref_1.ttt >=
-- 205199316
 ref_1.xxxxxxxx) 
                or (((1<>1)) 
                  or ((1=1)))) then (select student_id2 from students)
             else (select student_id2 from students)
             end
           as c15, 
        subq_0.c2 as c16
      from 
        (select  
              (select student_id3 from students)
                 as c0, 
              ref_0.student_id2 as c1, 
              ref_0.student_id as c2
            from 
              students as ref_0
            where (1=1)) as subq_0
      where null &
-- 1435511033
 case when (1<>1) then st_issimple
-- 921105608
(
            (select ttt from students3)
              ) else st_issimple
-- 921105608
(
            (select ttt from students3)
              ) end
          ) as subq_1
where subq_1.c7 /
-- 373511767
 case when case when (select ttt from students3)
             <
-- 838339348
 PERIOD_DIFF
-- 36664931
(
            (select xxxxxxxx from students3)
              ,
            null) then ATAN
-- 1085143671
(
          subq_1.c14,
          (select xxxxxxxx from students3)
            ) else ATAN
-- 1085143671
(
          subq_1.c14,
          (select xxxxxxxx from students3)
            ) end
         <
-- 764408731
 null then (select ttt from students3)
       else (select ttt from students3)
       end
    