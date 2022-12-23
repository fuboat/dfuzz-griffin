select  
  ref_0.xxxxxxxx as c0, 
  subq_1.c2 as c1, 
  subq_1.c11 as c2, 
  ELT
-- 909581460
(
    case when (select student_id3 from students)
           is not NULL then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
      ,
    ref_0.xxxxxxxx) as c3, 
  subq_1.c7 as c4, 
  ref_0.xxxxxxxx as c5, 
  subq_1.c4 as c6, 
  ref_0.xxxxxxxx as c7
from 
  students3 as ref_0
    right join (select  
          subq_0.c18 as c0, 
          subq_0.c3 as c1, 
          subq_0.c27 as c2, 
          JSON_KEYS
-- 1712143977
(
            subq_0.c11,
            (select ttt from students3)
              ) as c3, 
          subq_0.c0 as c4, 
          subq_0.c25 as c5, 
          subq_0.c2 as c6, 
          subq_0.c7 as c7, 
          subq_0.c16 as c8, 
          subq_0.c4 as c9, 
          (select student_id3 from students)
             as c10, 
          subq_0.c5 as c11, 
          subq_0.c21 as c12, 
          subq_0.c18 as c13, 
          case when EXISTS (
              select  
                  32 as c0
                from 
                  students as ref_2
                where subq_0.c11 LIKE
-- 1200230239
 (select ttt from students3)
                    ) then (select student_id from students)
               else (select student_id from students)
               end
             as c14
        from 
          (select  
                ref_1.student_id as c0, 
                ref_1.student_id as c1, 
                ref_1.student_id2 as c2, 
                ref_1.student_id2 as c3, 
                ref_1.student_id2 as c4, 
                ref_1.student_id as c5, 
                ref_1.student_id3 as c6, 
                ref_1.student_id as c7, 
                ref_1.student_id3 as c8, 
                ref_1.student_id2 as c9, 
                ref_1.student_id3 as c10, 
                (select xxxxxxxx from students3)
                   as c11, 
                ref_1.student_id2 as c12, 
                ref_1.student_id2 as c13, 
                ref_1.student_id3 as c14, 
                ref_1.student_id3 as c15, 
                ref_1.student_id3 as c16, 
                ref_1.student_id2 as c17, 
                ref_1.student_id3 as c18, 
                ref_1.student_id as c19, 
                ref_1.student_id2 as c20, 
                ref_1.student_id2 as c21, 
                ref_1.student_id2 as c22, 
                ref_1.student_id as c23, 
                ref_1.student_id3 as c24, 
                ref_1.student_id as c25, 
                ref_1.student_id3 as c26, 
                ref_1.student_id2 as c27, 
                ref_1.student_id2 as c28, 
                ref_1.student_id3 as c29, 
                ref_1.student_id as c30, 
                ref_1.student_id2 as c31
              from 
                students as ref_1
              where ref_1.student_id3 OR
-- 1223346087
 null) as subq_0
        where subq_0.c11 |
-- 308353411
 case when (subq_0.c11 &&
-- 1856657930
 subq_0.c11) 
              or ((subq_0.c11 ^
-- 1297682893
 (select ttt from students3)
                    ) 
                or (subq_0.c11 &
-- 721833452
 subq_0.c9)) then null else null end
            ) as subq_1
    on (ref_0.student_id4 = subq_1.c0 )
where case when subq_1.c1 =
-- 628864535
 subq_1.c6 then ref_0.ttt else ref_0.ttt end
     AND
-- 1780252258
 subq_1.c7