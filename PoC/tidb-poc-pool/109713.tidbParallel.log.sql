select  
  subq_1.c1 as c0, 
  subq_1.c0 as c1, 
  subq_1.c0 as c2, 
  DATE_FORMAT
-- 1180785758
(
    nullif(subq_1.c1,
      LTRIM
-- 1130961353
(
        SECOND
-- 1679299142
(
          (select ttt from students3)
            ))),
    subq_1.c0) as c3
from 
  (select  
        ref_0.student_id as c0, 
        ref_0.student_id3 as c1
      from 
        students as ref_0
          right join (select  
                ref_1.student_id as c0, 
                ref_1.student_id2 as c1, 
                ref_1.student_id as c2, 
                ref_1.student_id2 as c3
              from 
                students as ref_1
              where ((select xxxxxxxx from students3)
                     is NULL) 
                or (null <
-- 229713172
 ref_1.student_id3)) as subq_0
          on ((select xxxxxxxx from students3)
                 =
-- 2126558185
 (select xxxxxxxx from students3)
                )
      where case when null *
-- 376358898
 subq_0.c0 then VALUES
-- 150350359
(
            ref_0.student_id) else VALUES
-- 150350359
(
            ref_0.student_id) end
           /
-- 1972451449
 case when (EXISTS (
              select  
                  ref_0.student_id3 as c0, 
                  ref_0.student_id2 as c1, 
                  ref_0.student_id3 as c2, 
                  ref_2.ttt as c3, 
                  subq_0.c1 as c4, 
                  subq_0.c1 as c5, 
                  (select xxxxxxxx from students3)
                     as c6, 
                  ref_0.student_id2 as c7, 
                  subq_0.c2 as c8, 
                  subq_0.c3 as c9, 
                  ref_2.ttt as c10
                from 
                  students3 as ref_2
                where (subq_0.c2 is NULL) 
                  and (ref_2.ttt MOD
-- 1729887057
 ref_2.xxxxxxxx))) 
            and (((select ttt from students3)
                   <
-- 1653567869
 subq_0.c0) 
              or ((ref_0.student_id2 is not NULL) 
                and (subq_0.c3 ^
-- 2055825325
 null))) then (select ttt from students3)
             else (select ttt from students3)
             end
          ) as subq_1
where concat
-- 1563118325
(
    concat_ws
-- 739383281
(
      case when (null !=
-- 2132262458
 subq_1.c0) 
          or (subq_1.c1 is not NULL) then STR_TO_DATE
-- 254582474
(
          null,
          (select xxxxxxxx from students3)
            ) else STR_TO_DATE
-- 254582474
(
          null,
          (select xxxxxxxx from students3)
            ) end
        ,
      null)) <=
-- 157840563
 nullif(case when EXISTS (
        select  
            ref_3.xxxxxxxx as c0, 
            ref_5.xxxxxxxx as c1
          from 
            students3 as ref_3
              right join students as ref_4
                inner join students3 as ref_5
                  inner join students as ref_6
                  on (ref_5.student_id4 is not NULL)
                on ((1 ||
-- 1148917313
 43) 
                    or ((1=1)))
              on (ref_4.student_id3 !=
-- 334870019
 ref_6.student_id)
          where ref_5.xxxxxxxx XOR
-- 1765097602
 ref_3.ttt) then coalesce((select ttt from students3)
          ,
        (select ttt from students3)
          ) else coalesce((select ttt from students3)
          ,
        (select ttt from students3)
          ) end
      ,
    null)