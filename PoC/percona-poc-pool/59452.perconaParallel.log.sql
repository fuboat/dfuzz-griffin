select  
  st_overlaps
-- 1898320223
(
    subq_1.c18,
    null) as c0, 
  (select ttt from students3)
     as c1, 
  subq_1.c39 as c2, 
  subq_1.c2 as c3
from 
  (select  
        (select student_id from students)
           as c0, 
        subq_0.c2 as c1, 
        subq_0.c3 as c2, 
        subq_0.c0 as c3, 
        subq_0.c1 as c4, 
        subq_0.c2 as c5, 
        subq_0.c3 as c6, 
        subq_0.c3 as c7, 
        subq_0.c2 as c8, 
        (select student_id3 from students)
           as c9, 
        (select student_id from students)
           as c10, 
        subq_0.c0 as c11, 
        subq_0.c2 as c12, 
        case when EXISTS (
            select  
                ref_1.student_id3 as c0, 
                68 as c1, 
                ref_1.student_id2 as c2
              from 
                students as ref_1
              where (((1=1)) 
                  and (subq_0.c1 MOD
-- 610906037
 ref_1.student_id3)) 
                or (null <>
-- 654389463
 ref_1.student_id)) then 17 else 17 end
           as c13, 
        subq_0.c3 as c14, 
        subq_0.c2 as c15, 
        subq_0.c3 as c16, 
        subq_0.c0 as c17, 
        case when subq_0.c0 is not NULL then subq_0.c3 else subq_0.c3 end
           as c18, 
        subq_0.c1 as c19, 
        subq_0.c1 as c20, 
        subq_0.c0 as c21, 
        subq_0.c2 as c22, 
        subq_0.c0 as c23, 
        subq_0.c1 as c24, 
        (select student_id2 from students)
           as c25, 
        subq_0.c0 as c26, 
        (select student_id4 from students3)
           as c27, 
        subq_0.c1 as c28, 
        case when (1<>1) then subq_0.c0 else subq_0.c0 end
           as c29, 
        subq_0.c3 as c30, 
        subq_0.c2 as c31, 
        subq_0.c1 as c32, 
        case when subq_0.c3 >
-- 1237327641
 subq_0.c2 then subq_0.c0 else subq_0.c0 end
           as c33, 
        subq_0.c0 as c34, 
        subq_0.c3 as c35, 
        subq_0.c3 as c36, 
        subq_0.c1 as c37, 
        subq_0.c2 as c38, 
        subq_0.c0 as c39
      from 
        (select  
              ref_0.ttt as c0, 
              (select xxxxxxxx from students3)
                 as c1, 
              ref_0.student_id4 as c2, 
              ref_0.ttt as c3
            from 
              students3 as ref_0
            where ref_0.ttt is not NULL) as subq_0
      where (subq_0.c3 AND
-- 170377143
 subq_0.c1) 
        and ((subq_0.c2 is not NULL) 
          or (subq_0.c2 >
-- 393652891
 subq_0.c1))) as subq_1
where subq_1.c19 !=
-- 1191304091
 subq_1.c37