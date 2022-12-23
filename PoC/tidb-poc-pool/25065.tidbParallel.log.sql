select  
  case when (1<>1) then subq_1.c2 else subq_1.c2 end
     as c0, 
  subq_1.c0 as c1, 
  case when null <
-- 706043324
 nullif(coalesce(case when subq_1.c0 LIKE
-- 1472576335
 (select ttt from students3)
                 then (select ttt from students3)
               else (select ttt from students3)
               end
            ,
          (select ttt from students3)
            ),
        (select ttt from students3)
          ) then subq_1.c0 else subq_1.c0 end
     as c2, 
  subq_1.c1 as c3, 
  subq_1.c2 as c4, 
  subq_1.c2 as c5, 
  subq_1.c1 as c6, 
  subq_1.c1 as c7, 
  subq_1.c2 as c8, 
  subq_1.c3 as c9, 
  case when case when subq_1.c1 !=
-- 1365180540
 subq_1.c1 then case when subq_1.c0 OR
-- 1051858969
 null then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when subq_1.c0 OR
-- 1051858969
 null then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
         &&
-- 1255179497
 case when (select ttt from students3)
             /
-- 771151432
 null then null else null end
         then subq_1.c1 else subq_1.c1 end
     as c10
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c0 as c1, 
        ref_2.student_id2 as c2, 
        ref_1.student_id4 as c3
      from 
        (select  
                ref_0.student_id4 as c0
              from 
                students3 as ref_0
              where ref_0.xxxxxxxx !=
-- 2145174067
 ref_0.student_id4) as subq_0
          inner join students3 as ref_1
              right join students as ref_2
              on ((ref_1.ttt <
-- 601385644
 ref_1.xxxxxxxx) 
                  and (ref_1.ttt =
-- 476667372
 ref_1.ttt))
            right join students3 as ref_3
            on (ref_1.ttt is NULL)
          on (ref_3.xxxxxxxx *
-- 2142757034
 ref_3.ttt)
      where (1=1)) as subq_1
where (select ttt from students3)
     LIKE
-- 1812282134
 MAKE_SET
-- 1234644696
(
    (select ttt from students3)
      ,
    round
-- 823010272
(
      STRCMP
-- 2023334271
(
        coalesce(null,
          (select ttt from students3)
            ),
        VALUES
-- 1261227241
(
          subq_1.c2)),
      subq_1.c2))