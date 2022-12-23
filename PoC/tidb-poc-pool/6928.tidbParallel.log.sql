select  
  left
-- 1088942161
(
    subq_0.c0,
    subq_0.c0) as c0, 
  subq_0.c1 as c1, 
  subq_0.c1 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  76 as c6, 
  subq_0.c1 as c7, 
  subq_0.c1 as c8, 
  subq_0.c0 as c9, 
  subq_0.c0 as c10, 
  (select ttt from students3)
     as c11, 
  subq_0.c1 as c12, 
  subq_0.c1 as c13, 
  subq_0.c0 as c14, 
  TO_SECONDS
-- 135670537
(
    subq_0.c0) as c15, 
  subq_0.c0 as c16, 
  subq_0.c0 as c17, 
  subq_0.c1 as c18, 
  subq_0.c0 as c19, 
  subq_0.c0 as c20, 
  subq_0.c0 as c21, 
  case when TIMESTAMP
-- 1344281216
(
        null,
        nullif(null,
          null)) &
-- 962672025
 (select ttt from students3)
         then subq_0.c1 else subq_0.c1 end
     as c22, 
  case when subq_0.c1 is not NULL then case when EXISTS (
        select  
            subq_0.c0 as c0, 
            subq_0.c0 as c1, 
            (select student_id4 from students3)
               as c2
          from 
            students3 as ref_2
          where ref_2.student_id4 OR
-- 1532458454
 subq_0.c1) then subq_0.c1 else subq_0.c1 end
       else case when EXISTS (
        select  
            subq_0.c0 as c0, 
            subq_0.c0 as c1, 
            (select student_id4 from students3)
               as c2
          from 
            students3 as ref_2
          where ref_2.student_id4 OR
-- 1532458454
 subq_0.c1) then subq_0.c1 else subq_0.c1 end
       end
     as c23, 
  nullif(subq_0.c0,
    subq_0.c0) as c24, 
  subq_0.c1 as c25, 
  subq_0.c0 as c26
from 
  (select  
        ref_1.xxxxxxxx as c0, 
        ref_0.student_id4 as c1
      from 
        students3 as ref_0
          left join students3 as ref_1
          on ((1<>1))
      where ref_1.ttt is NULL) as subq_0
where coalesce(case when subq_0.c1 &&
-- 1065953055
 subq_0.c0 then VALUES
-- 922731303
(
        subq_0.c1) else VALUES
-- 922731303
(
        subq_0.c1) end
      ,
    octet_length
-- 2042121133
(
      (select ttt from students3)
        )) *
-- 827081697
 subq_0.c0