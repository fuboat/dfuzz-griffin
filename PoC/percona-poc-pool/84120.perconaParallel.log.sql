select  
  (select student_id2 from students)
     as c0
from 
  (select  
        subq_0.c0 as c0, 
        41 as c1, 
        subq_0.c0 as c2, 
        subq_0.c0 as c3, 
        subq_0.c0 as c4, 
        subq_0.c0 as c5, 
        subq_0.c0 as c6, 
        case when EXISTS (
            select  
                subq_0.c0 as c0, 
                ref_2.student_id2 as c1
              from 
                students as ref_2
              where (select student_id3 from students)
                   is NULL) then 3 else 3 end
           as c7, 
        subq_0.c0 as c8, 
        subq_0.c0 as c9, 
        subq_0.c0 as c10, 
        subq_0.c0 as c11, 
        subq_0.c0 as c12, 
        subq_0.c0 as c13, 
        subq_0.c0 as c14, 
        subq_0.c0 as c15, 
        subq_0.c0 as c16, 
        subq_0.c0 as c17, 
        subq_0.c0 as c18, 
        subq_0.c0 as c19, 
        subq_0.c0 as c20, 
        subq_0.c0 as c21, 
        (select student_id3 from students)
           as c22, 
        subq_0.c0 as c23, 
        subq_0.c0 as c24, 
        subq_0.c0 as c25, 
        subq_0.c0 as c26, 
        subq_0.c0 as c27, 
        subq_0.c0 as c28, 
        subq_0.c0 as c29, 
        subq_0.c0 as c30, 
        subq_0.c0 as c31, 
        subq_0.c0 as c32, 
        subq_0.c0 as c33, 
        subq_0.c0 as c34, 
        subq_0.c0 as c35, 
        subq_0.c0 as c36, 
        subq_0.c0 as c37, 
        subq_0.c0 as c38, 
        (select student_id from students)
           as c39, 
        subq_0.c0 as c40, 
        subq_0.c0 as c41, 
        subq_0.c0 as c42, 
        subq_0.c0 as c43, 
        subq_0.c0 as c44, 
        subq_0.c0 as c45, 
        subq_0.c0 as c46, 
        subq_0.c0 as c47
      from 
        (select  
              (select student_id from students)
                 as c0
            from 
              students3 as ref_0
            where EXISTS (
              select  
                  14 as c0, 
                  ref_1.student_id3 as c1, 
                  ref_0.ttt as c2, 
                  ref_0.ttt as c3, 
                  (select ttt from students3)
                     as c4, 
                  ref_0.ttt as c5, 
                  42 as c6, 
                  ref_0.student_id4 as c7, 
                  ref_1.student_id as c8, 
                  37 as c9, 
                  ref_0.xxxxxxxx as c10, 
                  ref_0.student_id4 as c11, 
                  ref_1.student_id as c12, 
                  ref_1.student_id2 as c13, 
                  ref_0.ttt as c14, 
                  ref_1.student_id as c15, 
                  ref_1.student_id2 as c16, 
                  ref_1.student_id as c17, 
                  ref_1.student_id3 as c18, 
                  ref_0.xxxxxxxx as c19, 
                  ref_0.xxxxxxxx as c20, 
                  ref_0.student_id4 as c21, 
                  ref_1.student_id3 as c22, 
                  ref_1.student_id as c23, 
                  ref_0.xxxxxxxx as c24, 
                  ref_0.ttt as c25, 
                  ref_0.student_id4 as c26, 
                  ref_0.student_id4 as c27, 
                  ref_0.xxxxxxxx as c28, 
                  ref_1.student_id2 as c29, 
                  ref_1.student_id2 as c30, 
                  (select student_id2 from students)
                     as c31
                from 
                  students as ref_1
                where ref_0.xxxxxxxx >=
-- 1878592328
 ref_1.student_id2)) as subq_0
      where nullif(null,
          (select xxxxxxxx from students3)
            ) AND
-- 1710462006
 subq_0.c0) as subq_1
where case when (case when (select ttt from students3)
               /
-- 1258101127
 null then null else null end
           &&
-- 254353544
 subq_1.c19) 
      or (subq_1.c38 XOR
-- 187196803
 case when ((null AND
-- 1710462006
 subq_1.c46) 
              or ((select xxxxxxxx from students3)
                   >=
-- 546846708
 (select xxxxxxxx from students3)
                  )) 
            and (((EXISTS (
                  select  
                      ref_3.student_id3 as c0, 
                      ref_3.student_id2 as c1, 
                      26 as c2
                    from 
                      students as ref_3
                    where (select ttt from students3)
                         &&
-- 1269584722
 null)) 
                and (subq_1.c21 LIKE
-- 977051348
 null)) 
              or (subq_1.c13 is NULL)) then st_difference
-- 983167789
(
            subq_1.c18,
            (select xxxxxxxx from students3)
              ) else st_difference
-- 983167789
(
            subq_1.c18,
            (select xxxxxxxx from students3)
              ) end
          ) then st_mlinefromwkb
-- 1020050407
(
      nullif((select xxxxxxxx from students3)
          ,
        null),
      subq_1.c41) else st_mlinefromwkb
-- 1020050407
(
      nullif((select xxxxxxxx from students3)
          ,
        null),
      subq_1.c41) end
     XOR
-- 551785646
 (select xxxxxxxx from students3)
    