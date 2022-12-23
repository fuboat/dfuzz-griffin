select  
  case when (1<>1) then ref_1.student_id2 else ref_1.student_id2 end
     as c0, 
  subq_0.c1 as c1
from 
  students as ref_0
      inner join students as ref_1
      on ((ref_0.student_id2 is NULL) 
          or ((((1=1)) 
              and ((select xxxxxxxx from students3)
                   >
-- 1826652348
 (select xxxxxxxx from students3)
                  )) 
            or ((1=1))))
    right join (select  
          ref_2.student_id2 as c0, 
          ref_2.student_id2 as c1, 
          ref_2.student_id2 as c2
        from 
          students as ref_2
        where (ref_2.student_id3 AND
-- 1135020495
 (select xxxxxxxx from students3)
              ) 
          and (null %
-- 27161948
 (select xxxxxxxx from students3)
              )) as subq_0
    on (((ref_0.student_id is not NULL) 
          and (((1<>1)) 
            and ((subq_0.c0 ||
-- 1835699501
 null) 
              or (((1=1)) 
                or (null MOD
-- 1427253737
 (select ttt from students3)
                    ))))) 
        or ((ref_1.student_id3 is not NULL) 
          or (subq_0.c0 |
-- 24371306
 ref_0.student_id2)))
where case when VALUES
-- 1746663006
(
        subq_0.c0) |
-- 398171543
 case when ref_1.student_id is NULL then (select ttt from students3)
           else (select ttt from students3)
           end
         then null else null end
     >=
-- 739314973
 subq_0.c1