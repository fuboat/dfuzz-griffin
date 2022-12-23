select  
  case when ((1<>1)) 
      or (subq_1.c3 ||
-- 994078901
 ST_MPointFromWKB
-- 940712368
(
          nullif(null,
            null))) then subq_1.c3 else subq_1.c3 end
     as c0, 
  subq_1.c2 as c1, 
  subq_1.c2 as c2, 
  subq_1.c5 as c3, 
  64 as c4, 
  YEAR
-- 2010731033
(
    (select xxxxxxxx from students3)
      ) as c5, 
  subq_1.c3 as c6, 
  subq_1.c5 as c7, 
  subq_1.c5 as c8, 
  subq_1.c3 as c9, 
  subq_1.c5 as c10, 
  47 as c11, 
  (select student_id2 from students)
     as c12
from 
  (select  
        case when EXISTS (
            select  
                61 as c0
              from 
                students as ref_1
              where subq_0.c7 MOD
-- 1820377544
 null) then 43 else 43 end
           as c0, 
        subq_0.c1 as c1, 
        nullif(subq_0.c1,
          subq_0.c2) as c2, 
        subq_0.c3 as c3, 
        (select student_id from students)
           as c4, 
        subq_0.c6 as c5
      from 
        (select  
              ref_0.student_id as c0, 
              ref_0.student_id as c1, 
              ref_0.student_id as c2, 
              ref_0.student_id3 as c3, 
              ref_0.student_id as c4, 
              ref_0.student_id3 as c5, 
              ref_0.student_id as c6, 
              (select ttt from students3)
                 as c7, 
              ref_0.student_id2 as c8, 
              ref_0.student_id2 as c9
            from 
              students as ref_0
            where (select xxxxxxxx from students3)
                 LIKE
-- 385074878
 (select ttt from students3)
                ) as subq_0
      where (subq_0.c3 %
-- 2126796926
 subq_0.c4) 
        or (subq_0.c7 ^
-- 438487184
 null)) as subq_1
where (null =
-- 1188504798
 subq_1.c3) 
  or ((select xxxxxxxx from students3)
       <=
-- 174266122
 (select xxxxxxxx from students3)
      )