select  
  subq_1.c6 as c0, 
  case when subq_1.c7 is not NULL then subq_1.c5 else subq_1.c5 end
     as c1, 
  subq_1.c0 as c2, 
  subq_1.c10 as c3
from 
  (select  
        subq_0.c3 as c0, 
        subq_0.c1 as c1, 
        subq_0.c1 as c2, 
        subq_0.c4 as c3, 
        subq_0.c6 as c4, 
        subq_0.c0 as c5, 
        subq_0.c3 as c6, 
        subq_0.c7 as c7, 
        subq_0.c1 as c8, 
        TIME_FORMAT
-- 1699208099
(
          null,
          case when EXISTS (
              select  
                  ref_1.ttt as c0, 
                  ref_1.xxxxxxxx as c1
                from 
                  students3 as ref_1
                where subq_0.c1 MOD
-- 99854762
 subq_0.c1) then null else null end
            ) as c9, 
        subq_0.c8 as c10, 
        subq_0.c0 as c11, 
        subq_0.c8 as c12, 
        subq_0.c2 as c13, 
        subq_0.c4 as c14, 
        subq_0.c1 as c15
      from 
        (select  
              ref_0.student_id3 as c0, 
              (select ttt from students3)
                 as c1, 
              ref_0.student_id3 as c2, 
              ref_0.student_id as c3, 
              ref_0.student_id3 as c4, 
              ref_0.student_id2 as c5, 
              ref_0.student_id2 as c6, 
              ref_0.student_id as c7, 
              ref_0.student_id3 as c8
            from 
              students as ref_0
            where (select ttt from students3)
                 >
-- 318329387
 ref_0.student_id) as subq_0
      where (subq_0.c6 is not NULL) 
        or (SHA2
-- 948081076
(
            subq_0.c1,
            subq_0.c1) &
-- 1175375365
 subq_0.c1)) as subq_1
where EXISTS (
  select  
      subq_1.c13 as c0, 
      subq_1.c7 as c1, 
      subq_1.c10 as c2, 
      subq_1.c3 as c3
    from 
      students as ref_2
    where coalesce(case when null AND
-- 1746332765
 (select xxxxxxxx from students3)
               then st_mpolyfromwkb
-- 1508509188
(
            subq_1.c1) else st_mpolyfromwkb
-- 1508509188
(
            subq_1.c1) end
          ,
        char_length
-- 626188629
(
          ref_2.student_id3)) &
-- 795092391
 subq_1.c10)