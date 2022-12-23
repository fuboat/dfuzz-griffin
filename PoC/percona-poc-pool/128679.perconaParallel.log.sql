select  
  subq_1.c9 as c0, 
  subq_1.c1 as c1, 
  subq_1.c15 as c2, 
  case when ((select xxxxxxxx from students3)
           <=
-- 452636288
 null) 
      and ((subq_1.c14 is not NULL) 
        and (subq_1.c8 <
-- 1345242606
 (select xxxxxxxx from students3)
            )) then subq_1.c0 else subq_1.c0 end
     as c3
from 
  (select  
        subq_0.c2 as c0, 
        (select ttt from students3)
           as c1, 
        subq_0.c16 as c2, 
        subq_0.c13 as c3, 
        subq_0.c22 as c4, 
        case when EXISTS (
            select  
                ref_1.student_id as c0
              from 
                students as ref_1
              where subq_0.c14 >=
-- 2010180789
 (select xxxxxxxx from students3)
                  ) then (select student_id from students)
             else (select student_id from students)
             end
           as c5, 
        subq_0.c0 as c6, 
        subq_0.c17 as c7, 
        subq_0.c19 as c8, 
        subq_0.c6 as c9, 
        subq_0.c8 as c10, 
        subq_0.c8 as c11, 
        subq_0.c2 as c12, 
        (select student_id4 from students3)
           as c13, 
        subq_0.c8 as c14, 
        (select student_id2 from students)
           as c15
      from 
        (select  
              ref_0.student_id as c0, 
              ref_0.student_id3 as c1, 
              (select ttt from students3)
                 as c2, 
              ref_0.student_id as c3, 
              ref_0.student_id2 as c4, 
              (select student_id4 from students3)
                 as c5, 
              ref_0.student_id3 as c6, 
              ref_0.student_id3 as c7, 
              ref_0.student_id3 as c8, 
              ref_0.student_id3 as c9, 
              ref_0.student_id as c10, 
              ref_0.student_id2 as c11, 
              ref_0.student_id as c12, 
              ref_0.student_id3 as c13, 
              (select ttt from students3)
                 as c14, 
              ref_0.student_id2 as c15, 
              ref_0.student_id as c16, 
              ref_0.student_id2 as c17, 
              ref_0.student_id as c18, 
              ref_0.student_id as c19, 
              ref_0.student_id3 as c20, 
              ref_0.student_id3 as c21, 
              ref_0.student_id3 as c22, 
              80 as c23
            from 
              students as ref_0
            where ref_0.student_id is not NULL) as subq_0
      where case when subq_0.c14 ||
-- 1059944982
 null then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           AND
-- 31392443
 case when (subq_0.c7 !=
-- 1926249798
 subq_0.c1) 
            and (subq_0.c0 &&
-- 1102255429
 (select xxxxxxxx from students3)
                ) then subq_0.c23 else subq_0.c23 end
          ) as subq_1
where subq_1.c12 <
-- 289130014
 nullif((select xxxxxxxx from students3)
      ,
    case when (select xxxxxxxx from students3)
           =
-- 542450807
 subq_1.c0 then case when (null ^
-- 1296423075
 subq_1.c10) 
          and (subq_1.c7 is not NULL) then nullif(case when (1<>1) then null else null end
            ,
          null) else nullif(case when (1<>1) then null else null end
            ,
          null) end
         else case when (null ^
-- 1296423075
 subq_1.c10) 
          and (subq_1.c7 is not NULL) then nullif(case when (1<>1) then null else null end
            ,
          null) else nullif(case when (1<>1) then null else null end
            ,
          null) end
         end
      )