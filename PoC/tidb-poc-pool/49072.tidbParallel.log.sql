select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1, 
  (select student_id4 from students3)
     as c2, 
  subq_1.c0 as c3, 
  subq_2.c0 as c4, 
  subq_0.c1 as c5
from 
  (select  
            ref_0.student_id3 as c0, 
            ref_0.student_id3 as c1
          from 
            students as ref_0
          where (EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_0.student_id3 as c1, 
                  ref_0.student_id3 as c2, 
                  ref_1.student_id as c3, 
                  ref_0.student_id as c4, 
                  65 as c5, 
                  ref_0.student_id as c6, 
                  ref_1.student_id as c7, 
                  ref_0.student_id3 as c8, 
                  ref_1.student_id2 as c9, 
                  ref_0.student_id3 as c10
                from 
                  students as ref_1
                where (1=1))) 
            or (null ||
-- 211583049
 (select xxxxxxxx from students3)
                )) as subq_0
      left join (select  
            ref_2.ttt as c0
          from 
            students3 as ref_2
              inner join students3 as ref_3
              on (ref_3.xxxxxxxx ||
-- 1301752615
 ref_2.student_id4)
          where (select student_id from students)
               MOD
-- 581348719
 ref_2.ttt) as subq_1
      on (subq_0.c1 OR
-- 1425046326
 subq_1.c0)
    left join (select  
          ref_4.student_id4 as c0
        from 
          students3 as ref_4
        where ref_4.student_id4 <>
-- 2135619633
 ref_4.xxxxxxxx) as subq_2
    on (case when (subq_2.c0 is not NULL) 
            and (null >
-- 263847379
 (select xxxxxxxx from students3)
                ) then subq_0.c1 else subq_0.c1 end
           >
-- 190445432
 subq_1.c0)
where subq_1.c0 <=
-- 1230293640
 case when null LIKE
-- 812135661
 subq_0.c1 then case when (select ttt from students3)
           is NULL then case when null *
-- 1597833693
 VALUES
-- 348598639
(
            subq_2.c0) then null else null end
         else case when null *
-- 1597833693
 VALUES
-- 348598639
(
            subq_2.c0) then null else null end
         end
       else case when (select ttt from students3)
           is NULL then case when null *
-- 1597833693
 VALUES
-- 348598639
(
            subq_2.c0) then null else null end
         else case when null *
-- 1597833693
 VALUES
-- 348598639
(
            subq_2.c0) then null else null end
         end
       end
    