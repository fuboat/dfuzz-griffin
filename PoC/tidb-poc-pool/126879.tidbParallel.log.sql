select  
  subq_0.c2 as c0, 
  subq_0.c9 as c1, 
  subq_0.c5 as c2, 
  subq_0.c8 as c3, 
  subq_0.c7 as c4, 
  subq_0.c7 as c5, 
  subq_0.c1 as c6
from 
  (select  
        ref_0.student_id3 as c0, 
        ref_1.student_id2 as c1, 
        ref_0.student_id3 as c2, 
        ref_1.student_id2 as c3, 
        ref_0.student_id3 as c4, 
        ref_0.student_id as c5, 
        ref_0.student_id2 as c6, 
        ref_1.student_id3 as c7, 
        ref_1.student_id2 as c8, 
        IFNULL
-- 476010050
(
          ref_1.student_id2,
          null) as c9
      from 
        students as ref_0
          left join students as ref_1
          on ((select xxxxxxxx from students3)
                 <
-- 2062606633
 (select ttt from students3)
                )
      where (((select xxxxxxxx from students3)
               !=
-- 1315859324
 ref_1.student_id2) 
          and ((select ttt from students3)
               <
-- 1090313984
 null)) 
        or (((EXISTS (
              select  
                  (select student_id3 from students)
                     as c0, 
                  ref_0.student_id3 as c1, 
                  ref_0.student_id as c2, 
                  ref_1.student_id as c3
                from 
                  students as ref_2
                where (select xxxxxxxx from students3)
                     >=
-- 1854703690
 (select ttt from students3)
                    )) 
            or (((select student_id from students)
                   &&
-- 695630512
 ref_0.student_id2) 
              or (((ref_1.student_id2 <
-- 273683402
 (select xxxxxxxx from students3)
                      ) 
                  and (ref_0.student_id >=
-- 1319146885
 (select xxxxxxxx from students3)
                      )) 
                and ((ref_0.student_id3 is NULL) 
                  or ((1<>1)))))) 
          or (ref_0.student_id2 is not NULL))) as subq_0
where (VALUES
-- 641988085
(
      subq_0.c1) <
-- 964406865
 BIN_TO_UUID
-- 464540076
(
      subq_0.c6,
      subq_0.c3)) 
  and (case when EXISTS (
        select  
            ref_3.student_id3 as c0, 
            subq_0.c3 as c1, 
            subq_0.c5 as c2, 
            subq_0.c4 as c3, 
            ref_3.student_id2 as c4, 
            subq_0.c2 as c5, 
            subq_0.c6 as c6, 
            ref_3.student_id2 as c7, 
            subq_0.c0 as c8
          from 
            students as ref_3
          where subq_0.c9 ||
-- 517574168
 subq_0.c9) then (select ttt from students3)
         else (select ttt from students3)
         end
       >
-- 978229010
 null)