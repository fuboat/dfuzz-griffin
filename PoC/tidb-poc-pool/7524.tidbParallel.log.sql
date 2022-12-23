select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1
from 
  (select  
          (select student_id from students)
             as c0
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx XOR
-- 1930772757
 ref_0.ttt) as subq_0
    left join students as ref_1
    on (((ref_1.student_id is not NULL) 
          and ((1<>1))) 
        and ((((EXISTS (
                select  
                    ref_1.student_id3 as c0
                  from 
                    students as ref_2
                  where null &
-- 1998898814
 ref_2.student_id)) 
              and ((select xxxxxxxx from students3)
                   &
-- 943947739
 (select ttt from students3)
                  )) 
            or (ref_1.student_id >=
-- 653448036
 (select xxxxxxxx from students3)
                )) 
          or ((ref_1.student_id3 OR
-- 885799631
 null) 
            or (subq_0.c0 is not NULL))))
where ROUND
-- 158303604
(
    case when ref_1.student_id /
-- 653468858
 case when ref_1.student_id3 is NULL then null else null end
           then null else null end
      ,
    (select xxxxxxxx from students3)
      ) <=
-- 619290071
 coalesce((select xxxxxxxx from students3)
      ,
    case when ((1=1)) 
        or (VALUES
-- 280707300
(
            ref_1.student_id3) MOD
-- 1450956042
 (select xxxxxxxx from students3)
            ) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      )