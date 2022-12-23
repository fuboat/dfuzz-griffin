select  
  subq_0.c2 as c0, 
  subq_0.c4 as c1, 
  subq_0.c2 as c2, 
  subq_0.c2 as c3, 
  subq_0.c4 as c4, 
  subq_0.c3 as c5
from 
  (select  
        ref_5.student_id2 as c0, 
        case when ref_1.xxxxxxxx *
-- 2142757034
 ref_1.ttt then ref_0.student_id else ref_0.student_id end
           as c1, 
        ref_5.student_id as c2, 
        nullif(ref_3.student_id,
          ref_4.student_id) as c3, 
        ref_0.student_id2 as c4
      from 
        students as ref_0
            inner join students3 as ref_1
                left join students as ref_2
                on (null MOD
-- 410409117
 ref_1.ttt)
              inner join students as ref_3
              on (ref_2.student_id = ref_3.student_id )
            on (ref_0.student_id3 = ref_3.student_id )
          left join students as ref_4
            left join students as ref_5
            on ((select xxxxxxxx from students3)
                   &
-- 855636226
 null)
          on (ref_1.xxxxxxxx is NULL)
      where ref_5.student_id is NULL) as subq_0
where JSON_MERGE_PATCH
-- 1476967137
(
    case when (null =
-- 1797073940
 (select xxxxxxxx from students3)
            ) 
        and (subq_0.c2 /
-- 1789366143
 subq_0.c2) then subq_0.c1 else subq_0.c1 end
      ,
    coalesce((select xxxxxxxx from students3)
        ,
      null)) <=
-- 1665947468
 coalesce(case when ((select xxxxxxxx from students3)
             <
-- 889023311
 REPEAT
-- 1437951605
(
            (select xxxxxxxx from students3)
              ,
            subq_0.c2)) 
        and ((null &&
-- 959997301
 subq_0.c4) 
          and (subq_0.c1 is NULL)) then MAKEDATE
-- 1104028380
(
        (select xxxxxxxx from students3)
          ,
        nullif(VALUES
-- 311524657
(
            subq_0.c0),
          (select ttt from students3)
            )) else MAKEDATE
-- 1104028380
(
        (select xxxxxxxx from students3)
          ,
        nullif(VALUES
-- 311524657
(
            subq_0.c0),
          (select ttt from students3)
            )) end
      ,
    JSON_LENGTH
-- 1054873513
(
      nullif(nullif(case when null !=
-- 1315634022
 (select xxxxxxxx from students3)
                 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ,
          null),
        nullif((select xxxxxxxx from students3)
            ,
          null)),
      (select ttt from students3)
        ))