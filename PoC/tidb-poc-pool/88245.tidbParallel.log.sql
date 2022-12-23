select  
  subq_1.c0 as c0, 
  case when 16 is not NULL then subq_1.c0 else subq_1.c0 end
     as c1, 
  subq_1.c0 as c2, 
  subq_1.c0 as c3, 
  subq_1.c0 as c4, 
  subq_1.c0 as c5, 
  subq_1.c0 as c6, 
  subq_1.c0 as c7
from 
  (select  
        subq_0.c3 as c0
      from 
        (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id3 as c1, 
                ref_0.student_id3 as c2, 
                ref_0.student_id as c3
              from 
                students as ref_0
              where (1=1)) as subq_0
          inner join students3 as ref_1
            left join students3 as ref_2
            on ((select xxxxxxxx from students3)
                   |
-- 524133589
 ref_1.student_id4)
          on (subq_0.c0 = ref_1.student_id4 )
      where VALUES
-- 1424415507
(
          subq_0.c2) ^
-- 1905241081
 ref_2.xxxxxxxx) as subq_1
where (case when (select xxxxxxxx from students3)
           XOR
-- 1026413173
 nullif((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ) then case when subq_1.c0 <
-- 1012502954
 (select ttt from students3)
             then null else null end
         else case when subq_1.c0 <
-- 1012502954
 (select ttt from students3)
             then null else null end
         end
       OR
-- 1281830857
 null) 
  and ((1=1))