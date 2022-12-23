select  
  COALESCE
-- 1367209095
(
    subq_0.c0) as c0, 
  subq_1.c1 as c1, 
  subq_1.c4 as c2
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id as c1
        from 
          students as ref_0
        where (((select xxxxxxxx from students3)
                 <
-- 968338082
 (select ttt from students3)
                ) 
            or (43 is not NULL)) 
          and (((ref_0.student_id is NULL) 
              and (ref_0.student_id2 AND
-- 661761152
 (select xxxxxxxx from students3)
                  )) 
            and (ref_0.student_id2 is NULL))) as subq_0
    right join (select  
          ref_1.student_id4 as c0, 
          ref_2.xxxxxxxx as c1, 
          ref_2.student_id4 as c2, 
          98 as c3, 
          ref_1.xxxxxxxx as c4, 
          50 as c5, 
          ref_1.xxxxxxxx as c6
        from 
          students3 as ref_1
            left join students3 as ref_2
            on ((ref_1.xxxxxxxx ^
-- 452456682
 ref_1.xxxxxxxx) 
                or (ref_2.ttt LIKE
-- 1144278050
 ref_1.ttt))
        where ref_1.student_id4 is not NULL) as subq_1
    on (subq_1.c1 ||
-- 1215828993
 subq_1.c3)
where null /
-- 8936987
 nullif(case when subq_1.c2 >
-- 726371155
 null then null else null end
      ,
    coalesce(VALUES
-- 63056055
(
        subq_1.c3),
      null))