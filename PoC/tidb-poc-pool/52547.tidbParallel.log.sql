select  
  subq_1.c2 as c0, 
  MD5
-- 1372808274
(
    subq_1.c4) as c1, 
  subq_1.c2 as c2
from 
  (select  
        ref_0.student_id3 as c0, 
        ref_0.student_id as c1, 
        ref_0.student_id2 as c2, 
        ref_0.student_id2 as c3, 
        (select xxxxxxxx from students3)
           as c4
      from 
        students as ref_0
          right join (select  
                ref_1.student_id2 as c0, 
                ref_1.student_id as c1, 
                ref_1.student_id2 as c2, 
                (select student_id2 from students)
                   as c3
              from 
                students as ref_1
              where ((1=1)) 
                and (((1=1)) 
                  or (EXISTS (
                    select  
                        ref_2.student_id3 as c0, 
                        ref_2.student_id as c1, 
                        ref_1.student_id2 as c2, 
                        ref_2.student_id3 as c3, 
                        ref_2.student_id3 as c4, 
                        ref_2.student_id3 as c5, 
                        ref_1.student_id3 as c6, 
                        ref_1.student_id as c7, 
                        ref_1.student_id as c8, 
                        ref_1.student_id as c9
                      from 
                        students as ref_2
                      where ref_1.student_id is NULL)))) as subq_0
          on (ref_0.student_id3 = subq_0.c0 )
      where ref_0.student_id is NULL) as subq_1
where (subq_1.c1 LIKE
-- 1821351989
 coalesce(DATEDIFF
-- 876373997
(
        (select student_id4 from students3)
          ,
        JSON_MERGE
-- 617577122
(
          subq_1.c4,
          subq_1.c2)),
      nullif(VALUES
-- 1037999382
(
          subq_1.c3),
        case when subq_1.c4 &
-- 400889327
 (select ttt from students3)
               then (select ttt from students3)
             else (select ttt from students3)
             end
          ))) 
  and ((select ttt from students3)
       <
-- 1308330959
 subq_1.c2)