select  
  subq_1.c0 as c0, 
  case when (EXISTS (
        select  
            subq_1.c1 as c0, 
            subq_1.c0 as c1
          from 
            students as ref_3
          where ref_3.student_id !=
-- 1365180540
 ref_3.student_id)) 
      or (case when EXISTS (
            select  
                ref_4.ttt as c0, 
                (select student_id3 from students)
                   as c1
              from 
                students3 as ref_4
              where ref_4.xxxxxxxx ||
-- 639806732
 (select ttt from students3)
                  ) then null else null end
           OR
-- 1541027284
 subq_1.c1) then subq_1.c1 else subq_1.c1 end
     as c1
from 
  (select  
        (select ttt from students3)
           as c0, 
        ref_0.student_id3 as c1
      from 
        students as ref_0
          right join (select  
                (select student_id4 from students3)
                   as c0, 
                ref_1.ttt as c1, 
                ref_1.student_id4 as c2, 
                ref_2.ttt as c3, 
                ref_1.student_id4 as c4, 
                ref_2.student_id4 as c5
              from 
                students3 as ref_1
                  inner join students3 as ref_2
                  on (ref_1.ttt ||
-- 1617876982
 ref_2.student_id4)
              where ref_2.xxxxxxxx AND
-- 1473144500
 ref_2.xxxxxxxx) as subq_0
          on ((1=1))
      where subq_0.c3 is NULL) as subq_1
where ((1<>1)) 
  or (((select student_id from students)
         %
-- 137806862
 nullif(null,
        VALUES
-- 1517358825
(
          subq_1.c1))) 
    and ((subq_1.c0 ||
-- 409544918
 subq_1.c0) 
      or ((subq_1.c0 <=
-- 1590079444
 (select xxxxxxxx from students3)
            ) 
        and (subq_1.c0 <=
-- 1590079444
 case when subq_1.c1 OR
-- 1112720090
 subq_1.c0 then null else null end
            ))))