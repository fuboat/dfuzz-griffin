select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1, 
  subq_0.c1 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c1 as c6
from 
  (select  
        ref_0.student_id as c0, 
        (select student_id4 from students3)
           as c1
      from 
        students as ref_0
          inner join students3 as ref_1
            right join students as ref_2
              inner join students as ref_3
                right join students3 as ref_4
                on ((1<>1))
              on (ref_2.student_id2 is not NULL)
            on (ref_1.student_id4 = ref_3.student_id )
          on ((1=1))
      where ref_3.student_id3 AND
-- 284341223
 97) as subq_0
where ATAN
-- 2094035706
(
    nullif(case when subq_0.c1 |
-- 1813277136
 case when subq_0.c0 is not NULL then (select ttt from students3)
               else (select ttt from students3)
               end
             then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      null),
    subq_0.c1) =
-- 788020566
 case when case when (null /
-- 568435215
 (select xxxxxxxx from students3)
              ) 
          and (subq_0.c0 %
-- 2138692985
 null) then VALUES
-- 1342047321
(
          subq_0.c0) else VALUES
-- 1342047321
(
          subq_0.c0) end
         XOR
-- 1838160984
 subq_0.c1 then case when (select ttt from students3)
           |
-- 1818595156
 subq_0.c1 then null else null end
       else case when (select ttt from students3)
           |
-- 1818595156
 subq_0.c1 then null else null end
       end
    