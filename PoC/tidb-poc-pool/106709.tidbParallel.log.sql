select  
  subq_0.c2 as c0, 
  subq_0.c7 as c1, 
  subq_0.c7 as c2, 
  subq_0.c0 as c3, 
  nullif(46,
    subq_0.c3) as c4, 
  subq_0.c7 as c5, 
  subq_0.c0 as c6, 
  subq_0.c3 as c7, 
  coalesce(subq_0.c2,
    subq_0.c4) as c8, 
  coalesce(subq_0.c0,
    subq_0.c1) as c9
from 
  (select  
        ref_1.student_id2 as c0, 
        (select student_id from students)
           as c1, 
        nullif(ref_0.student_id3,
          ref_2.student_id) as c2, 
        ref_1.student_id as c3, 
        ref_0.student_id as c4, 
        ref_0.student_id as c5, 
        ref_3.ttt as c6, 
        ref_2.student_id2 as c7
      from 
        students as ref_0
            inner join students as ref_1
            on ((ref_1.student_id is NULL) 
                and ((1<>1)))
          right join students as ref_2
            right join students3 as ref_3
            on (ref_2.student_id = ref_3.student_id4 )
          on ((select ttt from students3)
                 is NULL)
      where ref_3.ttt |
-- 262692685
 case when ref_3.xxxxxxxx =
-- 711645630
 ref_3.ttt then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
          ) as subq_0
where nullif(CONCAT
-- 1047196295
(
      coalesce(case when (select xxxxxxxx from students3)
               >
-- 648031326
 (select xxxxxxxx from students3)
               then case when null <
-- 1034949299
 subq_0.c5 then null else null end
             else case when null <
-- 1034949299
 subq_0.c5 then null else null end
             end
          ,
        null)),
    case when case when subq_0.c5 is not NULL then subq_0.c6 else subq_0.c6 end
           /
-- 1139901474
 VALUES
-- 1001271361
(
          subq_0.c2) then log
-- 650868717
(
        null,
        (select ttt from students3)
          ) else log
-- 650868717
(
        null,
        (select ttt from students3)
          ) end
      ) >=
-- 1775473788
 subq_0.c0