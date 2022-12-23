select  
  subq_0.c0 as c0, 
  ref_1.student_id as c1, 
  ref_1.student_id as c2, 
  (select ttt from students3)
     as c3, 
  ref_1.student_id2 as c4, 
  subq_0.c0 as c5
from 
  (select  
          ref_0.student_id2 as c0
        from 
          students as ref_0
        where null <
-- 2126980412
 (select xxxxxxxx from students3)
            ) as subq_0
    left join students as ref_1
    on (subq_0.c0 = ref_1.student_id )
where case when ref_1.student_id3 is NULL then VALUES
-- 1346615037
(
      ref_1.student_id) else VALUES
-- 1346615037
(
      ref_1.student_id) end
     *
-- 1102996716
 case when nullif((select ttt from students3)
          ,
        null) *
-- 1523381960
 (select ttt from students3)
         then null else null end
    