select  
  subq_0.c10 as c0, 
  subq_0.c5 as c1, 
  case when ((((subq_0.c4 |
-- 524133589
 subq_0.c7) 
            or (((select ttt from students3)
                   %
-- 1131176229
 subq_0.c1) 
              or (subq_0.c4 XOR
-- 1204275569
 subq_0.c5))) 
          or (subq_0.c3 %
-- 412776091
 subq_0.c7)) 
        or (subq_0.c0 <=
-- 1143408282
 case when subq_0.c7 is NULL then (select ttt from students3)
               else (select ttt from students3)
               end
            )) 
      and (((null |
-- 1543324176
 subq_0.c2) 
          or (subq_0.c2 is NULL)) 
        or ((subq_0.c4 AND
-- 1387036159
 subq_0.c4) 
          and (subq_0.c6 |
-- 345367818
 subq_0.c10))) then subq_0.c8 else subq_0.c8 end
     as c2, 
  subq_0.c4 as c3, 
  subq_0.c10 as c4, 
  subq_0.c8 as c5, 
  subq_0.c1 as c6, 
  subq_0.c0 as c7, 
  subq_0.c9 as c8, 
  subq_0.c1 as c9, 
  subq_0.c10 as c10, 
  (select ttt from students3)
     as c11, 
  subq_0.c10 as c12, 
  subq_0.c7 as c13, 
  subq_0.c1 as c14, 
  subq_0.c3 as c15, 
  subq_0.c3 as c16, 
  subq_0.c2 as c17, 
  subq_0.c7 as c18, 
  coalesce(subq_0.c8,
    subq_0.c6) as c19, 
  (select xxxxxxxx from students3)
     as c20, 
  subq_0.c9 as c21, 
  (select student_id3 from students)
     as c22, 
  case when subq_0.c10 is not NULL then 10 else 10 end
     as c23, 
  subq_0.c4 as c24, 
  (select xxxxxxxx from students3)
     as c25, 
  subq_0.c8 as c26, 
  subq_0.c2 as c27, 
  subq_0.c3 as c28, 
  subq_0.c10 as c29, 
  subq_0.c6 as c30
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_0.student_id as c1, 
        ref_0.student_id3 as c2, 
        (select student_id from students)
           as c3, 
        VALUES
-- 1777322269
(
          ref_1.student_id) as c4, 
        ref_0.student_id as c5, 
        ref_1.student_id2 as c6, 
        ref_0.student_id2 as c7, 
        ref_1.student_id as c8, 
        ref_1.student_id as c9, 
        ref_1.student_id as c10
      from 
        students as ref_0
          right join students as ref_1
          on (ref_0.student_id3 = ref_1.student_id )
      where ref_1.student_id2 is not NULL) as subq_0
where case when subq_0.c2 is NULL then atan2
-- 592483778
(
      case when subq_0.c4 *
-- 350322227
 subq_0.c4 then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      subq_0.c2) else atan2
-- 592483778
(
      case when subq_0.c4 *
-- 350322227
 subq_0.c4 then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      subq_0.c2) end
     MOD
-- 847228023
 case when (1<>1) then nullif(null,
      (select ttt from students3)
        ) else nullif(null,
      (select ttt from students3)
        ) end
    