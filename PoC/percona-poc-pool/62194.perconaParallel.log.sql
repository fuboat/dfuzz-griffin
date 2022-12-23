select  
  ref_0.student_id3 as c0, 
  78 as c1
from 
  students as ref_0
      left join students as ref_1
      on (ref_0.student_id is NULL)
    inner join (select  
          subq_0.c1 as c0, 
          case when EXISTS (
              select  
                  ref_3.student_id as c0, 
                  ref_3.student_id3 as c1
                from 
                  students as ref_3
                where subq_0.c3 is NULL) then 73 else 73 end
             as c1, 
          subq_0.c0 as c2, 
          subq_0.c1 as c3, 
          subq_0.c1 as c4
        from 
          (select  
                ref_2.xxxxxxxx as c0, 
                ref_2.student_id4 as c1, 
                ref_2.student_id4 as c2, 
                (select student_id4 from students3)
                   as c3
              from 
                students3 as ref_2
              where ref_2.xxxxxxxx is NULL) as subq_0
        where case when subq_0.c0 >=
-- 104820681
 subq_0.c0 then subq_0.c3 else subq_0.c3 end
             <
-- 637938249
 subq_0.c2) as subq_1
    on (ref_1.student_id3 = subq_1.c0 )
where (ref_1.student_id2 is not NULL) 
  or (case when null OR
-- 1978417211
 subq_1.c2 then 67 else 67 end
       AND
-- 1755341835
 null)