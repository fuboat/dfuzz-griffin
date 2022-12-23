select  
  subq_0.c0 as c0, 
  subq_0.c5 as c1
from 
  (select  
            ref_0.student_id2 as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id3 as c2, 
            ref_0.student_id3 as c3, 
            ref_0.student_id as c4, 
            (select xxxxxxxx from students3)
               as c5, 
            ref_0.student_id2 as c6, 
            ref_0.student_id2 as c7, 
            14 as c8
          from 
            students as ref_0
          where ref_0.student_id is not NULL) as subq_0
      right join students as ref_1
      on (subq_0.c2 = ref_1.student_id )
    right join (select  
          nullif(ref_2.student_id2,
            ref_2.student_id) as c0, 
          ref_2.student_id as c1, 
          ref_2.student_id2 as c2, 
          ref_2.student_id3 as c3
        from 
          students as ref_2
        where ref_2.student_id3 is not NULL) as subq_1
    on (subq_0.c5 /
-- 511850119
 subq_0.c5)
where case when (select ttt from students3)
         /
-- 1974526587
 nullif(VALUES
-- 1689977674
(
          subq_0.c0),
        (select ttt from students3)
          ) then case when ref_1.student_id3 OR
-- 1869050415
 subq_0.c5 then (select ttt from students3)
         else (select ttt from students3)
         end
       else case when ref_1.student_id3 OR
-- 1869050415
 subq_0.c5 then (select ttt from students3)
         else (select ttt from students3)
         end
       end
     XOR
-- 1434471058
 ref_1.student_id3