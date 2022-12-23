select  
  subq_0.c7 as c0, 
  decode
-- 495842816
(
    null,
    GREATEST
-- 315813605
(
      subq_0.c1,
      DATE
-- 192048860
(
        subq_0.c2))) as c1, 
  subq_0.c2 as c2, 
  subq_0.c2 as c3, 
  coalesce(subq_0.c0,
    FROM_UNIXTIME
-- 310273413
(
      subq_0.c3)) as c4, 
  subq_0.c1 as c5, 
  subq_0.c2 as c6, 
  subq_0.c3 as c7, 
  case when subq_0.c1 OR
-- 1106059479
 subq_0.c1 then subq_0.c5 else subq_0.c5 end
     as c8, 
  subq_0.c3 as c9, 
  subq_0.c7 as c10, 
  subq_0.c2 as c11, 
  subq_0.c1 as c12, 
  case when (1=1) then subq_0.c6 else subq_0.c6 end
     as c13, 
  subq_0.c2 as c14, 
  subq_0.c2 as c15, 
  subq_0.c7 as c16
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_2.xxxxxxxx as c1, 
        (select student_id3 from students)
           as c2, 
        ref_2.student_id4 as c3, 
        ref_0.student_id2 as c4, 
        ref_0.student_id as c5, 
        LEAST
-- 959171794
(
          ref_2.xxxxxxxx,
          ref_2.xxxxxxxx) as c6, 
        ref_0.student_id2 as c7, 
        ref_0.student_id2 as c8
      from 
        students as ref_0
          inner join students as ref_1
            left join students3 as ref_2
            on (ref_2.xxxxxxxx is not NULL)
          on ((1=1))
      where case when ref_2.xxxxxxxx !=
-- 1801979802
 ref_2.xxxxxxxx then ref_2.student_id4 else ref_2.student_id4 end
           is not NULL) as subq_0
where (coalesce(case when (1<>1) then null else null end
        ,
      case when subq_0.c1 AND
-- 235649157
 power
-- 308977413
(
            subq_0.c2,
            subq_0.c8) then null else null end
        ) ||
-- 272020127
 case when (nullif(subq_0.c7,
            subq_0.c4) >=
-- 950390868
 VALUES
-- 962564682
(
            subq_0.c1)) 
        or (subq_0.c5 is NULL) then subq_0.c5 else subq_0.c5 end
      ) 
  and ((1=1))