select  
  (select student_id from students)
     as c0, 
  62 as c1
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id3 as c1, 
          (select student_id2 from students)
             as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id as c6, 
          53 as c7, 
          ref_0.student_id as c8, 
          ref_0.student_id2 as c9, 
          ref_0.student_id3 as c10, 
          ref_0.student_id3 as c11, 
          ref_0.student_id3 as c12, 
          ref_0.student_id as c13, 
          ref_0.student_id as c14, 
          ref_0.student_id3 as c15
        from 
          students as ref_0
        where (((ref_0.student_id3 is NULL) 
              or ((ref_0.student_id3 is not NULL) 
                and ((1=1)))) 
            or (ref_0.student_id3 %
-- 1526901068
 ref_0.student_id2)) 
          and (null AND
-- 461669460
 (select ttt from students3)
              )) as subq_0
    right join students as ref_1
    on ((1=1))
where ((1<>1)) 
  or (LOG2
-- 706332892
(
      subq_0.c9) >
-- 78804478
 VALUES
-- 1355128121
(
      subq_0.c2))