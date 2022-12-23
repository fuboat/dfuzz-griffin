select  
  subq_0.c0 as c0, 
  (select ttt from students3)
     as c1, 
  subq_0.c2 as c2, 
  subq_0.c0 as c3, 
  subq_0.c2 as c4, 
  coalesce(subq_0.c1,
    subq_0.c2) as c5, 
  FROM_DAYS
-- 29747430
(
    (select xxxxxxxx from students3)
      ) as c6, 
  case when case when null &
-- 446255756
 (select xxxxxxxx from students3)
             then case when subq_0.c0 is not NULL then null else null end
           else case when subq_0.c0 is not NULL then null else null end
           end
         OR
-- 1055096860
 subq_0.c1 then subq_0.c2 else subq_0.c2 end
     as c7, 
  PERIOD_DIFF
-- 1751166370
(
    subq_0.c0,
    subq_0.c2) as c8, 
  subq_0.c0 as c9, 
  subq_0.c2 as c10, 
  case when IS_UUID
-- 1623103693
(
        nullif(sign
-- 1207169008
(
            null),
          case when (select xxxxxxxx from students3)
                 ^
-- 2103995154
 subq_0.c1 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            )) is not NULL then subq_0.c2 else subq_0.c2 end
     as c11, 
  coalesce(subq_0.c0,
    subq_0.c0) as c12, 
  subq_0.c0 as c13, 
  subq_0.c1 as c14, 
  subq_0.c2 as c15, 
  coalesce((select student_id from students)
      ,
    subq_0.c2) as c16, 
  subq_0.c1 as c17, 
  subq_0.c1 as c18
from 
  (select  
        ref_1.ttt as c0, 
        ref_3.student_id4 as c1, 
        ref_1.student_id4 as c2
      from 
        students as ref_0
            right join students3 as ref_1
              left join students3 as ref_2
              on (ref_1.xxxxxxxx = ref_2.xxxxxxxx )
            on (ref_2.ttt /
-- 852144106
 (select xxxxxxxx from students3)
                  )
          right join students3 as ref_3
            inner join students as ref_4
            on ((ref_4.student_id2 XOR
-- 765928468
 ref_3.xxxxxxxx) 
                and (((select xxxxxxxx from students3)
                       LIKE
-- 749856158
 ref_3.xxxxxxxx) 
                  or (ref_4.student_id is not NULL)))
          on (ref_1.ttt >
-- 1820025014
 ref_3.xxxxxxxx)
      where ref_3.xxxxxxxx %
-- 926987596
 ref_3.ttt) as subq_0
where (nullif(UNIX_TIMESTAMP
-- 119575968
(
        subq_0.c0),
      VALUES
-- 1686634414
(
        subq_0.c0)) |
-- 1047435893
 subq_0.c0) 
  or (82 ||
-- 782183311
 INSTR
-- 501223409
(
      null,
      subq_0.c0))