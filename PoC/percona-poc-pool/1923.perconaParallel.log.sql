select  
  (select xxxxxxxx from students3)
     as c0, 
  51 as c1, 
  subq_1.c0 as c2, 
  subq_1.c7 as c3, 
  subq_1.c10 as c4, 
  ref_0.ttt as c5
from 
  students3 as ref_0
    right join (select  
          subq_0.c7 as c0, 
          subq_0.c1 as c1, 
          subq_0.c1 as c2, 
          subq_0.c10 as c3, 
          subq_0.c1 as c4, 
          subq_0.c1 as c5, 
          subq_0.c6 as c6, 
          nullif(subq_0.c2,
            subq_0.c0) as c7, 
          subq_0.c8 as c8, 
          subq_0.c1 as c9, 
          subq_0.c4 as c10, 
          subq_0.c0 as c11, 
          subq_0.c1 as c12, 
          case when EXISTS (
              select  
                  ref_2.student_id2 as c0, 
                  ref_2.student_id2 as c1
                from 
                  students as ref_2
                where subq_0.c1 is not NULL) then 97 else 97 end
             as c13, 
          subq_0.c1 as c14, 
          subq_0.c3 as c15, 
          subq_0.c3 as c16, 
          subq_0.c2 as c17, 
          subq_0.c4 as c18, 
          subq_0.c1 as c19, 
          (select student_id from students)
             as c20, 
          subq_0.c7 as c21, 
          (select student_id2 from students)
             as c22
        from 
          (select  
                ref_1.student_id2 as c0, 
                (select xxxxxxxx from students3)
                   as c1, 
                ref_1.student_id2 as c2, 
                ref_1.student_id3 as c3, 
                ref_1.student_id3 as c4, 
                ref_1.student_id as c5, 
                ref_1.student_id as c6, 
                ref_1.student_id2 as c7, 
                ref_1.student_id2 as c8, 
                ref_1.student_id3 as c9, 
                ref_1.student_id3 as c10
              from 
                students as ref_1
              where (null LIKE
-- 867470845
 (select xxxxxxxx from students3)
                    ) 
                and ((select xxxxxxxx from students3)
                     OR
-- 1789908814
 (select ttt from students3)
                    )) as subq_0
        where subq_0.c9 &&
-- 2107116985
 subq_0.c1) as subq_1
    on (ref_0.student_id4 = subq_1.c0 )
where ref_0.ttt *
-- 949682252
 ref_0.ttt