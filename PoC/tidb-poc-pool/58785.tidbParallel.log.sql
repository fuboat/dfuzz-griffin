select  
  ref_1.student_id3 as c0, 
  subq_0.c2 as c1, 
  subq_0.c6 as c2, 
  ref_1.student_id as c3, 
  ref_1.student_id3 as c4, 
  ref_1.student_id as c5
from 
  (select  
          (select student_id3 from students)
             as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id2 as c2, 
          (select xxxxxxxx from students3)
             as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id2 as c6, 
          80 as c7
        from 
          students as ref_0
        where null XOR
-- 1857718659
 (select ttt from students3)
            ) as subq_0
    left join students as ref_1
    on (subq_0.c7 = ref_1.student_id )
where coalesce(subq_0.c5,
    subq_0.c5) ^
-- 1090924387
 case when ref_1.student_id2 is NULL then case when (((EXISTS (
              select  
                  subq_0.c5 as c0, 
                  ref_2.xxxxxxxx as c1, 
                  subq_0.c6 as c2, 
                  ref_1.student_id2 as c3, 
                  ref_2.student_id4 as c4, 
                  ref_2.xxxxxxxx as c5, 
                  (select student_id from students)
                     as c6
                from 
                  students3 as ref_2
                where (1=1))) 
            and (subq_0.c3 <
-- 231684179
 null)) 
          and ((select ttt from students3)
               ||
-- 1737891187
 null)) 
        and (subq_0.c3 AND
-- 1715695020
 subq_0.c0) then case when ref_1.student_id2 is NULL then VALUES
-- 1520764736
(
          subq_0.c3) else VALUES
-- 1520764736
(
          subq_0.c3) end
         else case when ref_1.student_id2 is NULL then VALUES
-- 1520764736
(
          subq_0.c3) else VALUES
-- 1520764736
(
          subq_0.c3) end
         end
       else case when (((EXISTS (
              select  
                  subq_0.c5 as c0, 
                  ref_2.xxxxxxxx as c1, 
                  subq_0.c6 as c2, 
                  ref_1.student_id2 as c3, 
                  ref_2.student_id4 as c4, 
                  ref_2.xxxxxxxx as c5, 
                  (select student_id from students)
                     as c6
                from 
                  students3 as ref_2
                where (1=1))) 
            and (subq_0.c3 <
-- 231684179
 null)) 
          and ((select ttt from students3)
               ||
-- 1737891187
 null)) 
        and (subq_0.c3 AND
-- 1715695020
 subq_0.c0) then case when ref_1.student_id2 is NULL then VALUES
-- 1520764736
(
          subq_0.c3) else VALUES
-- 1520764736
(
          subq_0.c3) end
         else case when ref_1.student_id2 is NULL then VALUES
-- 1520764736
(
          subq_0.c3) else VALUES
-- 1520764736
(
          subq_0.c3) end
         end
       end
    