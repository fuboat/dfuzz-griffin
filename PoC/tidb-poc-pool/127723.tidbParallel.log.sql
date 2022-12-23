select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c1 as c2, 
  coalesce(subq_0.c0,
    CONCAT_WS
-- 1577988308
(
      subq_0.c0,
      40)) as c3, 
  subq_0.c1 as c4, 
  subq_0.c1 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  repeat
-- 1192954674
(
    (select student_id from students)
      ,
    subq_0.c1) as c8
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        ref_1.xxxxxxxx as c1
      from 
        students3 as ref_0
          left join students3 as ref_1
            inner join students as ref_2
            on (ref_1.student_id4 = ref_2.student_id )
          on (((ref_0.xxxxxxxx XOR
-- 214472154
 ref_1.xxxxxxxx) 
                or (ref_0.ttt LIKE
-- 1057256109
 ref_1.xxxxxxxx)) 
              or (ref_0.ttt =
-- 773273718
 ref_2.student_id))
      where VALUES
-- 944090200
(
          ref_0.ttt) ||
-- 43768504
 ref_1.ttt) as subq_0
where (case when subq_0.c1 is NULL then case when (1<>1) then JSON_MERGE
-- 1151170311
(
          subq_0.c1,
          subq_0.c1) else JSON_MERGE
-- 1151170311
(
          subq_0.c1,
          subq_0.c1) end
         else case when (1<>1) then JSON_MERGE
-- 1151170311
(
          subq_0.c1,
          subq_0.c1) else JSON_MERGE
-- 1151170311
(
          subq_0.c1,
          subq_0.c1) end
         end
       OR
-- 2082360401
 (select ttt from students3)
      ) 
  or ((case when subq_0.c1 is not NULL then FIND_IN_SET
-- 661676259
(
          subq_0.c1,
          subq_0.c0) else FIND_IN_SET
-- 661676259
(
          subq_0.c1,
          subq_0.c0) end
         >
-- 866755776
 case when subq_0.c1 XOR
-- 495169080
 (select ttt from students3)
             then case when 53 !=
-- 647722663
 (select student_id from students)
               then 2 else 2 end
           else case when 53 !=
-- 647722663
 (select student_id from students)
               then 2 else 2 end
           end
        ) 
    and (radians
-- 1458812897
(
        subq_0.c0) is NULL))