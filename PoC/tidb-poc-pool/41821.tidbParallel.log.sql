select  
  subq_1.c0 as c0, 
  (select student_id4 from students3)
     as c1, 
  subq_1.c0 as c2, 
  subq_1.c1 as c3, 
  subq_1.c1 as c4
from 
  (select  
        subq_0.c3 as c0, 
        ref_0.student_id2 as c1
      from 
        students as ref_0
          right join (select  
                ref_1.student_id as c0, 
                ref_1.student_id as c1, 
                ref_1.student_id2 as c2, 
                ref_1.student_id as c3, 
                ref_1.student_id as c4, 
                ref_1.student_id as c5, 
                ref_1.student_id2 as c6
              from 
                students as ref_1
              where ref_1.student_id &&
-- 2086983807
 (select ttt from students3)
                  ) as subq_0
          on (null >
-- 1612870036
 null)
      where (subq_0.c5 is not NULL) 
        or ((select xxxxxxxx from students3)
             %
-- 318513885
 INSTR
-- 1288761018
(
            null,
            null))) as subq_1
where nullif(case when null !=
-- 613461296
 subq_1.c1 then (select ttt from students3)
         else (select ttt from students3)
         end
      ,
    case when (((null MOD
-- 363238199
 (select xxxxxxxx from students3)
                ) 
            and ((select xxxxxxxx from students3)
                 !=
-- 980755098
 (select ttt from students3)
                )) 
          or ((1<>1))) 
        or (((null *
-- 944795869
 subq_1.c0) 
            or (null OR
-- 823839559
 (select ttt from students3)
                )) 
          or (null *
-- 1016427366
 85)) then null else null end
      ) <=
-- 1793957324
 nullif(null,
    coalesce(VALUES
-- 1479958465
(
        subq_1.c0),
      case when (select xxxxxxxx from students3)
             *
-- 1016427366
 subq_1.c1 then case when subq_1.c0 is not NULL then case when (select ttt from students3)
                 ||
-- 820923254
 subq_1.c1 then null else null end
             else case when (select ttt from students3)
                 ||
-- 820923254
 subq_1.c1 then null else null end
             end
           else case when subq_1.c0 is not NULL then case when (select ttt from students3)
                 ||
-- 820923254
 subq_1.c1 then null else null end
             else case when (select ttt from students3)
                 ||
-- 820923254
 subq_1.c1 then null else null end
             end
           end
        ))