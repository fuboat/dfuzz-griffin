select  
  subq_0.c5 as c0, 
  subq_0.c20 as c1, 
  subq_0.c1 as c2, 
  subq_0.c18 as c3, 
  subq_0.c9 as c4, 
  subq_0.c5 as c5, 
  subq_0.c17 as c6, 
  subq_0.c3 as c7, 
  subq_0.c9 as c8, 
  subq_0.c13 as c9, 
  subq_0.c13 as c10, 
  subq_0.c5 as c11, 
  SEC_TO_TIME
-- 2116545772
(
    TIMESTAMP
-- 622858860
(
      subq_0.c14,
      (select xxxxxxxx from students3)
        )) as c12, 
  subq_0.c7 as c13
from 
  (select  
        ref_0.student_id as c0, 
        ref_0.student_id2 as c1, 
        ref_1.student_id as c2, 
        ref_1.student_id3 as c3, 
        ref_0.student_id2 as c4, 
        ref_1.student_id3 as c5, 
        ref_0.student_id as c6, 
        ref_1.student_id3 as c7, 
        ref_1.student_id as c8, 
        ref_0.student_id2 as c9, 
        ref_1.student_id as c10, 
        ref_1.student_id2 as c11, 
        ref_0.student_id3 as c12, 
        ref_0.student_id2 as c13, 
        ref_1.student_id3 as c14, 
        FIND_IN_SET
-- 1974571475
(
          (select ttt from students3)
            ,
          (select student_id from students)
            ) as c15, 
        ref_1.student_id3 as c16, 
        ref_1.student_id as c17, 
        case when (1=1) then ref_1.student_id else ref_1.student_id end
           as c18, 
        ref_0.student_id3 as c19, 
        ref_1.student_id as c20, 
        ref_1.student_id3 as c21, 
        ref_0.student_id as c22
      from 
        students as ref_0
          right join students as ref_1
          on (ref_0.student_id2 = ref_1.student_id )
      where (ref_0.student_id2 is NULL) 
        or (ref_0.student_id3 >=
-- 1486222842
 case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_2.student_id3 as c1, 
                  ref_0.student_id3 as c2, 
                  ref_0.student_id as c3
                from 
                  students as ref_2
                where 81 >=
-- 653448036
 null) then null else null end
            )) as subq_0
where case when (subq_0.c9 <
-- 1172755590
 subq_0.c15) 
      or ((select xxxxxxxx from students3)
           LIKE
-- 136495343
 VALUES
-- 1397401777
(
          subq_0.c15)) then subq_0.c14 else subq_0.c14 end
     !=
-- 1967513926
 subq_0.c14