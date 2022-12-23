select  
  ref_2.student_id2 as c0, 
  ref_5.student_id2 as c1, 
  ref_6.ttt as c2, 
  35 as c3
from 
  (select  
          subq_0.c0 as c0, 
          subq_0.c0 as c1, 
          subq_0.c0 as c2, 
          case when EXISTS (
              select  
                  (select student_id3 from students)
                     as c0, 
                  ref_1.student_id as c1, 
                  ref_1.student_id as c2, 
                  subq_0.c0 as c3, 
                  subq_0.c0 as c4, 
                  subq_0.c0 as c5, 
                  ref_1.student_id3 as c6, 
                  subq_0.c0 as c7
                from 
                  students as ref_1
                where subq_0.c0 is NULL) then 45 else 45 end
             as c3, 
          subq_0.c0 as c4, 
          (select student_id4 from students3)
             as c5, 
          subq_0.c0 as c6, 
          (select ttt from students3)
             as c7, 
          subq_0.c0 as c8, 
          subq_0.c0 as c9, 
          subq_0.c0 as c10, 
          subq_0.c0 as c11, 
          subq_0.c0 as c12, 
          subq_0.c0 as c13, 
          subq_0.c0 as c14, 
          (select ttt from students3)
             as c15, 
          subq_0.c0 as c16, 
          (select student_id2 from students)
             as c17
        from 
          (select  
                (select xxxxxxxx from students3)
                   as c0
              from 
                students as ref_0
              where ref_0.student_id >
-- 1295480495
 null) as subq_0
        where ((subq_0.c0 %
-- 1587885244
 (select ttt from students3)
                ) 
            and ((42 ||
-- 648649305
 41) 
              or (97 |
-- 603754323
 subq_0.c0))) 
          or ((subq_0.c0 <>
-- 856473434
 (select ttt from students3)
                ) 
            or ((select student_id from students)
                 <
-- 1965742689
 null))) as subq_1
    left join students as ref_2
          inner join students3 as ref_3
          on ((ref_2.student_id2 >
-- 1967995701
 ref_2.student_id3) 
              or (EXISTS (
                select  
                    ref_2.student_id3 as c0, 
                    ref_2.student_id as c1, 
                    ref_2.student_id2 as c2, 
                    ref_4.student_id as c3, 
                    ref_4.student_id2 as c4, 
                    ref_4.student_id2 as c5, 
                    ref_3.student_id4 as c6, 
                    ref_2.student_id3 as c7, 
                    ref_2.student_id as c8
                  from 
                    students as ref_4
                  where (1<>1))))
        right join students as ref_5
        on (ref_3.ttt OR
-- 293159380
 ref_3.xxxxxxxx)
      inner join students3 as ref_6
      on ((1=1))
    on (ref_6.student_id4 <>
-- 1903013370
 subq_1.c16)
where (1=1)