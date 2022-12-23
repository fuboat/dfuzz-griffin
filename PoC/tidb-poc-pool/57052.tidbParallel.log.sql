select  
  subq_1.c1 as c0, 
  subq_1.c1 as c1
from 
  (select  
        VALUES
-- 1851329519
(
          ref_1.student_id) as c0, 
        ref_0.student_id3 as c1
      from 
        students as ref_0
              inner join students as ref_1
              on (ref_1.student_id ^
-- 1291554098
 null)
            right join students as ref_2
            on (EXISTS (
                select  
                    ref_0.student_id3 as c0, 
                    ref_3.ttt as c1
                  from 
                    students3 as ref_3
                  where (1<>1)))
          left join (select  
                ref_4.student_id4 as c0, 
                10 as c1, 
                ref_4.ttt as c2, 
                ref_4.ttt as c3, 
                ref_4.ttt as c4, 
                ref_4.ttt as c5
              from 
                students3 as ref_4
              where EXISTS (
                select  
                    ref_4.student_id4 as c0, 
                    ref_4.student_id4 as c1, 
                    ref_4.student_id4 as c2, 
                    ref_5.student_id2 as c3
                  from 
                    students as ref_5
                  where ((1<>1)) 
                    or ((ref_5.student_id >
-- 105575579
 ref_4.xxxxxxxx) 
                      and ((1=1))))) as subq_0
          on (((EXISTS (
                  select  
                      ref_1.student_id2 as c0, 
                      subq_0.c2 as c1, 
                      ref_2.student_id as c2
                    from 
                      students as ref_6
                    where (1=1))) 
                or (subq_0.c5 ||
-- 1502781486
 (select xxxxxxxx from students3)
                    )) 
              or ((1=1)))
      where coalesce(subq_0.c3,
          case when ((1<>1)) 
              and ((1<>1)) then subq_0.c2 else subq_0.c2 end
            ) OR
-- 1505193512
 (select xxxxxxxx from students3)
          ) as subq_1
where subq_1.c1 %
-- 137806862
 subq_1.c0