select  
  subq_0.c3 as c0
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_0.student_id2 as c1, 
        (select student_id4 from students3)
           as c2, 
        ref_1.student_id2 as c3
      from 
        students as ref_0
          right join students as ref_1
          on (ref_1.student_id is not NULL)
      where 22 ||
-- 733327814
 (select ttt from students3)
          ) as subq_0
where (select student_id4 from students3)
     XOR
-- 394633074
 case when subq_0.c0 &
-- 1411549676
 case when subq_0.c3 <>
-- 1069755936
 subq_0.c0 then VALUES
-- 1517358825
(
          subq_0.c0) else VALUES
-- 1517358825
(
          subq_0.c0) end
         then coalesce(case when (EXISTS (
            select  
                (select student_id4 from students3)
                   as c0
              from 
                students as ref_2
              where ((1<>1)) 
                and ((((select xxxxxxxx from students3)
                         *
-- 2142757034
 null) 
                    or ((ref_2.student_id3 LIKE
-- 2416949
 ref_2.student_id2) 
                      and (((1=1)) 
                        and ((select xxxxxxxx from students3)
                             <=
-- 1665947468
 (select ttt from students3)
                            )))) 
                  or ((1=1))))) 
          and ((select student_id from students)
               |
-- 991810563
 null) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ,
      case when (subq_0.c1 /
-- 1789366143
 subq_0.c1) 
          and (null <=
-- 1569229320
 subq_0.c0) then HOUR
-- 825791694
(
          null) else HOUR
-- 825791694
(
          null) end
        ) else coalesce(case when (EXISTS (
            select  
                (select student_id4 from students3)
                   as c0
              from 
                students as ref_2
              where ((1<>1)) 
                and ((((select xxxxxxxx from students3)
                         *
-- 2142757034
 null) 
                    or ((ref_2.student_id3 LIKE
-- 2416949
 ref_2.student_id2) 
                      and (((1=1)) 
                        and ((select xxxxxxxx from students3)
                             <=
-- 1665947468
 (select ttt from students3)
                            )))) 
                  or ((1=1))))) 
          and ((select student_id from students)
               |
-- 991810563
 null) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ,
      case when (subq_0.c1 /
-- 1789366143
 subq_0.c1) 
          and (null <=
-- 1569229320
 subq_0.c0) then HOUR
-- 825791694
(
          null) else HOUR
-- 825791694
(
          null) end
        ) end
    