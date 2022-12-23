select  
  LEFT
-- 1140858988
(
    nullif((select xxxxxxxx from students3)
        ,
      ROUND
-- 148214896
(
        (select ttt from students3)
          ,
        case when ((select xxxxxxxx from students3)
                 LIKE
-- 1407392292
 (select ttt from students3)
                ) 
            and (null !=
-- 1804289383
 (select ttt from students3)
                ) then HOUR
-- 138172497
(
            subq_1.c3) else HOUR
-- 138172497
(
            subq_1.c3) end
          )),
    null) as c0, 
  subq_1.c0 as c1, 
  ref_2.student_id3 as c2, 
  ref_2.student_id3 as c3, 
  ref_2.student_id2 as c4, 
  subq_1.c4 as c5, 
  subq_1.c5 as c6, 
  subq_1.c3 as c7, 
  ref_2.student_id3 as c8, 
  ref_2.student_id3 as c9, 
  subq_1.c4 as c10, 
  ref_2.student_id3 as c11, 
  ref_2.student_id as c12, 
  ref_2.student_id3 as c13, 
  ref_2.student_id3 as c14, 
  ref_2.student_id3 as c15, 
  subq_1.c5 as c16
from 
  (select  
          8 as c0, 
          subq_0.c2 as c1, 
          subq_0.c4 as c2, 
          subq_0.c3 as c3, 
          subq_0.c4 as c4, 
          subq_0.c1 as c5
        from 
          (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id3 as c3, 
                ref_0.student_id3 as c4
              from 
                students as ref_0
              where (select xxxxxxxx from students3)
                   =
-- 2006811972
 ref_0.student_id3) as subq_0
        where (EXISTS (
            select  
                subq_0.c2 as c0
              from 
                students3 as ref_1
              where subq_0.c0 OR
-- 1788014412
 ref_1.ttt)) 
          or ((select ttt from students3)
               ^
-- 1204275569
 (select ttt from students3)
              )) as subq_1
    left join students as ref_2
    on (case when subq_1.c1 &
-- 752392754
 ref_2.student_id3 then (select ttt from students3)
             else (select ttt from students3)
             end
           %
-- 1131176229
 subq_1.c5)
where coalesce((select xxxxxxxx from students3)
      ,
    (select xxxxxxxx from students3)
      ) >=
-- 150517567
 case when coalesce(coalesce(case when subq_1.c2 /
-- 2130794395
 null then (select ttt from students3)
               else (select ttt from students3)
               end
            ,
          (select ttt from students3)
            ),
        FIELD
-- 313823293
(
          nullif((select ttt from students3)
              ,
            (select ttt from students3)
              ),
          (select xxxxxxxx from students3)
            )) >
-- 1343606042
 VALUES
-- 1028676782
(
        subq_1.c1) then JSON_STORAGE_SIZE
-- 943116035
(
      PERIOD_ADD
-- 1782806240
(
        ref_2.student_id,
        ref_2.student_id)) else JSON_STORAGE_SIZE
-- 943116035
(
      PERIOD_ADD
-- 1782806240
(
        ref_2.student_id,
        ref_2.student_id)) end
    