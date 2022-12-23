select  
  ref_0.student_id2 as c0, 
  subq_1.c8 as c1, 
  subq_1.c5 as c2
from 
  students as ref_0
    left join (select  
          subq_0.c1 as c0, 
          subq_0.c1 as c1, 
          subq_0.c0 as c2, 
          subq_0.c1 as c3, 
          subq_0.c2 as c4, 
          subq_0.c2 as c5, 
          86 as c6, 
          case when EXISTS (
              select  
                  ref_2.xxxxxxxx as c0, 
                  (select student_id from students)
                     as c1, 
                  subq_0.c0 as c2, 
                  ref_2.ttt as c3, 
                  (select student_id2 from students)
                     as c4, 
                  ref_2.xxxxxxxx as c5, 
                  subq_0.c0 as c6
                from 
                  students3 as ref_2
                where EXISTS (
                  select  
                      ref_3.student_id4 as c0
                    from 
                      students3 as ref_3
                    where subq_0.c0 &
-- 761389028
 null)) then (select student_id4 from students3)
               else (select student_id4 from students3)
               end
             as c7, 
          subq_0.c2 as c8, 
          subq_0.c0 as c9, 
          subq_0.c1 as c10
        from 
          (select  
                (select xxxxxxxx from students3)
                   as c0, 
                ref_1.student_id4 as c1, 
                ref_1.ttt as c2
              from 
                students3 as ref_1
              where null >=
-- 741569729
 ref_1.xxxxxxxx) as subq_0
        where (subq_0.c2 is NULL) 
          and (subq_0.c1 !=
-- 1629714539
 subq_0.c0)) as subq_1
    on (ref_0.student_id = subq_1.c0 )
where (subq_1.c8 /
-- 227368749
 subq_1.c2) 
  or (subq_1.c0 is not NULL)