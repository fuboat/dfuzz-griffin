select  
  82 as c0, 
  subq_1.c1 as c1
from 
  (select  
        ref_1.student_id as c0, 
        subq_0.c8 as c1, 
        subq_0.c6 as c2
      from 
        (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id as c1, 
                ref_0.student_id2 as c2, 
                ref_0.student_id2 as c3, 
                ref_0.student_id as c4, 
                ref_0.student_id2 as c5, 
                ref_0.student_id as c6, 
                ref_0.student_id2 as c7, 
                ref_0.student_id2 as c8, 
                ref_0.student_id as c9
              from 
                students as ref_0
              where ref_0.student_id3 is not NULL) as subq_0
          left join students as ref_1
          on (((null /
-- 1432114613
 null) 
                and (null >=
-- 1034514500
 (select ttt from students3)
                    )) 
              or (null =
-- 917679292
 null))
      where (1=1)) as subq_1
where ((VALUES
-- 336428585
(
        subq_1.c1) XOR
-- 553160358
 STRCMP
-- 1580048074
(
        (select xxxxxxxx from students3)
          ,
        case when (select xxxxxxxx from students3)
               AND
-- 559301039
 null then null else null end
          )) 
    or (subq_1.c0 ||
-- 639806732
 case when ((select ttt from students3)
               *
-- 1409959708
 subq_1.c0) 
          or ((select ttt from students3)
               %
-- 1131176229
 subq_1.c2) then concat_ws
-- 791396296
(
          subq_1.c0,
          case when subq_1.c2 MOD
-- 2016764524
 (select ttt from students3)
                 then null else null end
            ) else concat_ws
-- 791396296
(
          subq_1.c0,
          case when subq_1.c2 MOD
-- 2016764524
 (select ttt from students3)
                 then null else null end
            ) end
        )) 
  and ((subq_1.c0 is NULL) 
    and (((1=1)) 
      or ((EXISTS (
          select  
              subq_1.c0 as c0, 
              ref_2.ttt as c1, 
              subq_1.c1 as c2, 
              subq_1.c2 as c3, 
              subq_1.c2 as c4, 
              ref_2.student_id4 as c5, 
              subq_1.c1 as c6, 
              subq_1.c0 as c7, 
              ref_2.ttt as c8, 
              subq_1.c0 as c9, 
              ref_2.ttt as c10, 
              ref_2.ttt as c11, 
              ref_2.student_id4 as c12, 
              subq_1.c2 as c13, 
              subq_1.c0 as c14, 
              subq_1.c0 as c15, 
              ref_2.ttt as c16, 
              subq_1.c0 as c17, 
              subq_1.c2 as c18, 
              subq_1.c2 as c19
            from 
              students3 as ref_2
            where subq_1.c1 %
-- 137806862
 ref_2.xxxxxxxx)) 
        and (null &&
-- 1194953865
 (select xxxxxxxx from students3)
            ))))