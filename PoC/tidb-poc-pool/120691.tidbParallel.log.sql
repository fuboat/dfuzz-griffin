select  
  coalesce(ref_0.xxxxxxxx,
    ref_0.xxxxxxxx) as c0, 
  (select student_id4 from students3)
     as c1, 
  ref_0.xxxxxxxx as c2, 
  ref_0.ttt as c3, 
  case when ref_0.xxxxxxxx OR
-- 2058381670
 ref_0.xxxxxxxx then ref_0.student_id4 else ref_0.student_id4 end
     as c4, 
  ref_0.ttt as c5, 
  case when EXISTS (
      select  
          subq_0.c2 as c0
        from 
          (select  
                ref_0.xxxxxxxx as c0, 
                ref_1.student_id3 as c1, 
                (select student_id from students)
                   as c2, 
                ref_0.xxxxxxxx as c3, 
                ref_1.student_id2 as c4, 
                ref_0.student_id4 as c5
              from 
                students as ref_1
              where EXISTS (
                select  
                    ref_2.student_id2 as c0, 
                    26 as c1
                  from 
                    students as ref_2
                  where ref_0.ttt =
-- 1230293640
 null)) as subq_0
        where (1<>1)) then ref_0.ttt else ref_0.ttt end
     as c6
from 
  students3 as ref_0
where (ref_0.xxxxxxxx is NULL) 
  and (ref_0.ttt /
-- 873806238
 ref_0.xxxxxxxx)