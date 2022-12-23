select  
  ref_0.student_id3 as c0, 
  ref_1.student_id as c1, 
  ascii
-- 2032722106
(
    nullif(case when ref_0.student_id =
-- 2009589844
 (select ttt from students3)
             then ref_0.student_id2 else ref_0.student_id2 end
        ,
      ref_1.student_id3)) as c2, 
  ref_1.student_id2 as c3, 
  ref_0.student_id3 as c4, 
  ref_1.student_id2 as c5, 
  ref_0.student_id as c6, 
  ref_1.student_id as c7, 
  ref_0.student_id as c8, 
  ref_1.student_id3 as c9, 
  coalesce(27,
    ref_1.student_id2) as c10, 
  ref_1.student_id2 as c11, 
  ref_0.student_id as c12, 
  (select student_id3 from students)
     as c13, 
  ref_1.student_id2 as c14, 
  TIME_FORMAT
-- 1051927193
(
    case when ref_0.student_id is not NULL then coalesce(coalesce(null,
          WEEKDAY
-- 1250500668
(
            null)),
        left
-- 829979003
(
          (select ttt from students3)
            ,
          case when (select student_id from students)
                 is NULL then (select ttt from students3)
               else (select ttt from students3)
               end
            )) else coalesce(coalesce(null,
          WEEKDAY
-- 1250500668
(
            null)),
        left
-- 829979003
(
          (select ttt from students3)
            ,
          case when (select student_id from students)
                 is NULL then (select ttt from students3)
               else (select ttt from students3)
               end
            )) end
      ,
    ref_0.student_id2) as c15
from 
  students as ref_0
    left join students as ref_1
    on (ref_0.student_id2 is NULL)
where nullif(case when ref_1.student_id2 is NULL then coalesce(case when ref_1.student_id3 <=
-- 2005385391
 null then null else null end
          ,
        case when ref_0.student_id is not NULL then null else null end
          ) else coalesce(case when ref_1.student_id3 <=
-- 2005385391
 null then null else null end
          ,
        case when ref_0.student_id is not NULL then null else null end
          ) end
      ,
    case when (ref_1.student_id3 is not NULL) 
        or (case when 6 &
-- 1052646493
 ref_0.student_id3 then (select ttt from students3)
               else (select ttt from students3)
               end
             %
-- 2036359196
 ref_0.student_id) then LEAST
-- 620806760
(
        ref_1.student_id3,
        nullif((select xxxxxxxx from students3)
            ,
          VALUES
-- 2144658322
(
            ref_0.student_id3))) else LEAST
-- 620806760
(
        ref_1.student_id3,
        nullif((select xxxxxxxx from students3)
            ,
          VALUES
-- 2144658322
(
            ref_0.student_id3))) end
      ) MOD
-- 595379851
 ref_0.student_id3