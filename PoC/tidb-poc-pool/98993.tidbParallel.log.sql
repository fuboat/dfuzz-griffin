select  
  case when JSON_KEYS
-- 1301053842
(
        coalesce(nullif((select xxxxxxxx from students3)
              ,
            null),
          (select xxxxxxxx from students3)
            ),
        ref_1.student_id) &
-- 855636226
 ref_0.student_id then ref_1.student_id2 else ref_1.student_id2 end
     as c0, 
  ref_1.student_id as c1, 
  (select student_id from students)
     as c2, 
  ref_0.student_id as c3, 
  ref_1.student_id as c4
from 
  students as ref_0
    right join students as ref_1
    on (case when ref_1.student_id3 !=
-- 1350490027
 (select ttt from students3)
               then (select ttt from students3)
             else (select ttt from students3)
             end
           !=
-- 1804289383
 (select ttt from students3)
          )
where (EXISTS (
    select  
        ref_1.student_id2 as c0, 
        ref_1.student_id as c1, 
        ref_0.student_id2 as c2
      from 
        students3 as ref_2
      where ref_2.xxxxxxxx >=
-- 1309383303
 8)) 
  or ((case when (select ttt from students3)
             <
-- 1351797369
 ref_1.student_id then case when ((1=1)) 
            or ((1=1)) then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when ((1=1)) 
            or ((1=1)) then (select ttt from students3)
             else (select ttt from students3)
             end
           end
         !=
-- 596516649
 VALUES
-- 2070199088
(
        ref_1.student_id2)) 
    and ((null ^
-- 983631233
 (select ttt from students3)
          ) 
      or (nullif((select ttt from students3)
            ,
          nullif((select ttt from students3)
              ,
            null)) =
-- 298625210
 ref_0.student_id)))