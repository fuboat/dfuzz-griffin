select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1, 
  subq_0.c1 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  subq_0.c1 as c5, 
  (select student_id2 from students)
     as c6, 
  subq_0.c0 as c7, 
  case when subq_0.c1 >=
-- 1629382593
 nullif(null,
        case when EXISTS (
            select  
                subq_0.c0 as c0, 
                subq_0.c0 as c1, 
                ref_6.xxxxxxxx as c2, 
                subq_0.c0 as c3, 
                subq_0.c0 as c4, 
                ref_6.student_id4 as c5
              from 
                students3 as ref_6
              where subq_0.c0 ||
-- 1622453485
 subq_0.c0) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ) then subq_0.c1 else subq_0.c1 end
     as c8, 
  subq_0.c1 as c9, 
  subq_0.c1 as c10, 
  subq_0.c1 as c11, 
  subq_0.c0 as c12, 
  JSON_LENGTH
-- 109670046
(
    subq_0.c0,
    case when ((1=1)) 
        and (null OR
-- 114921437
 (select ttt from students3)
            ) then WEEK
-- 2012287537
(
        case when null AND
-- 195678776
 subq_0.c0 then null else null end
          ,
        (select student_id from students)
          ) else WEEK
-- 2012287537
(
        case when null AND
-- 195678776
 subq_0.c0 then null else null end
          ,
        (select student_id from students)
          ) end
      ) as c13, 
  subq_0.c1 as c14, 
  subq_0.c1 as c15, 
  case when CHAR_LENGTH
-- 883237338
(
        null) is not NULL then subq_0.c0 else subq_0.c0 end
     as c16, 
  subq_0.c1 as c17
from 
  (select  
        ref_4.student_id4 as c0, 
        case when ref_3.student_id4 is not NULL then ref_1.ttt else ref_1.ttt end
           as c1
      from 
        students3 as ref_0
            inner join students3 as ref_1
            on ((ref_1.student_id4 XOR
-- 1869050415
 ref_0.student_id4) 
                or (ref_0.student_id4 <=
-- 2097962404
 ref_1.student_id4))
          right join students as ref_2
              inner join students3 as ref_3
                left join students3 as ref_4
                on (ref_3.student_id4 is NULL)
              on ((1=1))
            inner join students3 as ref_5
            on ((1<>1))
          on (ref_0.ttt = ref_4.ttt )
      where (1=1)) as subq_0
where case when (subq_0.c0 is NULL) 
      or (VALUES
-- 414447381
(
          subq_0.c1) &
-- 1926700989
 subq_0.c0) then subq_0.c1 else subq_0.c1 end
     >
-- 1336772066
 case when subq_0.c1 <
-- 338853646
 case when subq_0.c1 <
-- 338853646
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
         then (select student_id4 from students3)
       else (select student_id4 from students3)
       end
    