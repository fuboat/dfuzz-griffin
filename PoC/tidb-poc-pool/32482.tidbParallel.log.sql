select  
  7 as c0, 
  subq_0.c1 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c1 as c4, 
  nullif(subq_0.c0,
    (select ttt from students3)
      ) as c5, 
  subq_0.c0 as c6, 
  subq_0.c1 as c7, 
  (select ttt from students3)
     as c8, 
  coalesce(subq_0.c0,
    COLLATION
-- 146051735
(
      subq_0.c1)) as c9, 
  nullif(subq_0.c1,
    subq_0.c1) as c10, 
  LOG
-- 1879154040
(
    coalesce(null,
      nullif(AES_DECRYPT
-- 431942921
(
          subq_0.c0,
          null),
        coalesce(null,
          case when subq_0.c1 is NULL then null else null end
            ))),
    subq_0.c0) as c11
from 
  (select  
        ref_1.ttt as c0, 
        ref_2.student_id as c1
      from 
        students as ref_0
            left join students3 as ref_1
            on (ref_1.xxxxxxxx =
-- 296566081
 ref_1.ttt)
          inner join students as ref_2
            right join students as ref_3
            on ((1=1))
          on (ref_1.xxxxxxxx <
-- 1655236785
 20)
      where ref_1.student_id4 MOD
-- 1156819037
 ref_1.ttt) as subq_0
where (subq_0.c1 !=
-- 207069206
 (select student_id from students)
      ) 
  or (((((1<>1)) 
        or ((select xxxxxxxx from students3)
             *
-- 851179724
 (select xxxxxxxx from students3)
            )) 
      or (subq_0.c1 %
-- 1153959982
 subq_0.c1)) 
    or ((subq_0.c0 !=
-- 614318431
 case when subq_0.c1 is not NULL then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ) 
      or ((VALUES
-- 368079945
(
            subq_0.c1) >=
-- 131723069
 (select xxxxxxxx from students3)
            ) 
        or (case when (1=1) then null else null end
             <>
-- 1482635233
 (select xxxxxxxx from students3)
            ))))