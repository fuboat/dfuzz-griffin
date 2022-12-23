select  
  subq_0.c0 as c0, 
  case when ELT
-- 1578716908
(
        subq_0.c0,
        case when ((select ttt from students3)
                 ^
-- 1675518157
 (select ttt from students3)
                ) 
            and ((select ttt from students3)
                 LIKE
-- 1144522535
 null) then null else null end
          ) is not NULL then (select student_id2 from students)
       else (select student_id2 from students)
       end
     as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  coalesce(27,
    subq_0.c0) as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8, 
  subq_0.c0 as c9, 
  subq_0.c0 as c10, 
  subq_0.c0 as c11, 
  (select student_id3 from students)
     as c12, 
  json_object
-- 1959558365
(
    YEARWEEK
-- 708443037
(
      (select xxxxxxxx from students3)
        ,
      null),
    (select xxxxxxxx from students3)
      ) as c13, 
  subq_0.c0 as c14, 
  subq_0.c0 as c15, 
  TIMEDIFF
-- 38301418
(
    case when case when ((subq_0.c0 ^
-- 410228794
 (select ttt from students3)
                  ) 
              or ((((select ttt from students3)
                       LIKE
-- 1186090428
 null) 
                  or (((select xxxxxxxx from students3)
                         /
-- 1939964443
 subq_0.c0) 
                    and (subq_0.c0 <
-- 1096689772
 (select ttt from students3)
                        ))) 
                or ((select xxxxxxxx from students3)
                     |
-- 435889744
 subq_0.c0))) 
            or (subq_0.c0 <=
-- 1402586708
 subq_0.c0) then null else null end
           >=
-- 982936784
 (select xxxxxxxx from students3)
           then PERIOD_DIFF
-- 1514722040
(
        coalesce((select ttt from students3)
            ,
          (select ttt from students3)
            ),
        subq_0.c0) else PERIOD_DIFF
-- 1514722040
(
        coalesce((select ttt from students3)
            ,
          (select ttt from students3)
            ),
        subq_0.c0) end
      ,
    case when subq_0.c0 is NULL then null else null end
      ) as c16, 
  subq_0.c0 as c17, 
  subq_0.c0 as c18, 
  subq_0.c0 as c19, 
  subq_0.c0 as c20
from 
  (select  
        ref_2.student_id as c0
      from 
        students as ref_0
            right join students3 as ref_1
            on ((select xxxxxxxx from students3)
                   OR
-- 887077888
 (select xxxxxxxx from students3)
                  )
          left join students as ref_2
            right join students as ref_3
            on ((select ttt from students3)
                   AND
-- 1750003033
 ref_3.student_id2)
          on (ref_0.student_id2 |
-- 1021784812
 ref_3.student_id2)
      where ((ref_3.student_id2 <
-- 2027907669
 ref_1.xxxxxxxx) 
          and (ref_1.xxxxxxxx <>
-- 1856669179
 ref_1.student_id4)) 
        or (ref_1.xxxxxxxx >
-- 105575579
 ref_0.student_id2)) as subq_0
where nullif(nullif(JSON_ARRAY
-- 2032652302
(
        nullif(null,
          (select xxxxxxxx from students3)
            ),
        case when (select ttt from students3)
               <=
-- 1308044878
 (select xxxxxxxx from students3)
               then (select ttt from students3)
             else (select ttt from students3)
             end
          ),
      (select ttt from students3)
        ),
    upper
-- 311760060
(
      (select ttt from students3)
        )) ^
-- 1675518157
 least
-- 1660316701
(
    COS
-- 2124898138
(
      VALUES
-- 540380270
(
        subq_0.c0)),
    case when (select student_id from students)
           is not NULL then subq_0.c0 else subq_0.c0 end
      )