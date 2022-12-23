select  
  ref_1.student_id3 as c0, 
  ref_0.student_id2 as c1
from 
  students as ref_0
    right join students as ref_1
    on (ref_0.student_id2 ||
-- 911804951
 ref_1.student_id3)
where (case when ref_0.student_id2 *
-- 1974526587
 ref_1.student_id then atan
-- 2126190206
(
        case when ref_0.student_id /
-- 1398104335
 null then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        case when null ^
-- 1150387176
 (select xxxxxxxx from students3)
               then case when ref_1.student_id3 ^
-- 314219929
 null then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when ref_1.student_id3 ^
-- 314219929
 null then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
          ) else atan
-- 2126190206
(
        case when ref_0.student_id /
-- 1398104335
 null then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        case when null ^
-- 1150387176
 (select xxxxxxxx from students3)
               then case when ref_1.student_id3 ^
-- 314219929
 null then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when ref_1.student_id3 ^
-- 314219929
 null then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
          ) end
       ^
-- 932884083
 coalesce(VALUES
-- 1859771896
(
        ref_1.student_id),
      null)) 
  or ((select student_id from students)
       =
-- 249322792
 case when ref_0.student_id2 &&
-- 668439097
 null then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      )