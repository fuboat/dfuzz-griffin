select  
  (select xxxxxxxx from students3)
     as c0, 
  9 as c1
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c7 as c1, 
        81 as c2, 
        subq_0.c3 as c3, 
        subq_0.c6 as c4, 
        subq_0.c8 as c5, 
        subq_0.c7 as c6, 
        subq_0.c3 as c7, 
        subq_0.c7 as c8, 
        subq_0.c3 as c9, 
        subq_0.c8 as c10, 
        case when EXISTS (
            select  
                subq_0.c2 as c0, 
                ref_1.student_id2 as c1, 
                61 as c2, 
                ref_1.student_id as c3, 
                (select student_id from students)
                   as c4
              from 
                students as ref_1
              where ref_1.student_id2 is NULL) then 92 else 92 end
           as c11, 
        subq_0.c8 as c12, 
        subq_0.c5 as c13, 
        HOUR
-- 1281144944
(
          subq_0.c2) as c14, 
        subq_0.c10 as c15, 
        subq_0.c3 as c16, 
        60 as c17, 
        subq_0.c10 as c18, 
        subq_0.c1 as c19
      from 
        (select  
              ref_0.student_id3 as c0, 
              ref_0.student_id as c1, 
              (select xxxxxxxx from students3)
                 as c2, 
              ref_0.student_id3 as c3, 
              ref_0.student_id2 as c4, 
              ref_0.student_id3 as c5, 
              ref_0.student_id3 as c6, 
              ref_0.student_id2 as c7, 
              ref_0.student_id3 as c8, 
              ref_0.student_id3 as c9, 
              ref_0.student_id as c10
            from 
              students as ref_0
            where ((select ttt from students3)
                   OR
-- 68514333
 (select xxxxxxxx from students3)
                  ) 
              and (((ref_0.student_id is not NULL) 
                  or (ref_0.student_id2 %
-- 1135689117
 null)) 
                and (ref_0.student_id >=
-- 447298536
 ref_0.student_id))) as subq_0
      where nullif(subq_0.c2,
          subq_0.c2) >
-- 1903269124
 subq_0.c4) as subq_1
where case when (subq_1.c12 ||
-- 1453242454
 case when (1=1) then subq_1.c16 else subq_1.c16 end
          ) 
      or ((subq_1.c14 &&
-- 2148489
 subq_1.c19) 
        or ((1=1))) then case when subq_1.c17 &
-- 1709625266
 (select ttt from students3)
           then null else null end
       else case when subq_1.c17 &
-- 1709625266
 (select ttt from students3)
           then null else null end
       end
     <>
-- 2070787169
 case when (null &&
-- 1060401703
 subq_1.c15) 
      or (subq_1.c6 MOD
-- 1538245797
 subq_1.c16) then null else null end
    