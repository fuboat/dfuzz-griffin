select  
  coalesce(left
-- 333748328
(
      subq_0.c0,
      case when subq_0.c0 is not NULL then case when (null OR
-- 231320970
 (select xxxxxxxx from students3)
                ) 
            and ((subq_0.c1 >
-- 686215406
 null) 
              or (ref_1.student_id2 OR
-- 1025609941
 subq_0.c0)) then null else null end
           else case when (null OR
-- 231320970
 (select xxxxxxxx from students3)
                ) 
            and ((subq_0.c1 >
-- 686215406
 null) 
              or (ref_1.student_id2 OR
-- 1025609941
 subq_0.c0)) then null else null end
           end
        ),
    case when ref_1.student_id2 is NULL then coalesce(null,
        case when (select xxxxxxxx from students3)
               |
-- 638359223
 null then case when (1<>1) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when (1<>1) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
          ) else coalesce(null,
        case when (select xxxxxxxx from students3)
               |
-- 638359223
 null then case when (1<>1) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when (1<>1) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
          ) end
      ) as c0, 
  subq_0.c1 as c1, 
  ref_1.student_id3 as c2, 
  subq_0.c0 as c3, 
  ref_1.student_id as c4, 
  74 as c5, 
  subq_0.c0 as c6, 
  ref_1.student_id as c7
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.student_id4 as c1
        from 
          students3 as ref_0
        where ref_0.student_id4 AND
-- 1927874975
 ref_0.xxxxxxxx) as subq_0
    left join students as ref_1
    on (ref_1.student_id2 is not NULL)
where VALUES
-- 654543435
(
    subq_0.c0) |
-- 391307067
 ref_1.student_id2