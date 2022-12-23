select  
  ref_0.student_id2 as c0
from 
  students as ref_0
        left join (select  
              ref_1.student_id as c0, 
              ref_1.student_id2 as c1
            from 
              students as ref_1
            where (select xxxxxxxx from students3)
                 <
-- 285884625
 ref_1.student_id3) as subq_0
        on ((null =
-- 2044835613
 ref_0.student_id) 
            and ((EXISTS (
                select  
                    ref_2.student_id as c0, 
                    ref_2.student_id as c1, 
                    subq_0.c0 as c2, 
                    subq_0.c1 as c3, 
                    ref_2.student_id2 as c4
                  from 
                    students as ref_2
                  where (select xxxxxxxx from students3)
                       >=
-- 935390716
 ref_2.student_id3)) 
              or (ref_0.student_id is not NULL)))
      right join students as ref_3
      on (((ref_0.student_id2 is not NULL) 
            and ((select ttt from students3)
                 ||
-- 1734750190
 (select ttt from students3)
                )) 
          and ((null ||
-- 464563928
 null) 
            and (((select ttt from students3)
                   <=
-- 2004627902
 subq_0.c0) 
              and ((null >=
-- 1758934158
 null) 
                and (ref_0.student_id2 !=
-- 1887372903
 ref_3.student_id)))))
    inner join students3 as ref_4
    on (ref_4.ttt <
-- 1398104335
 ref_4.xxxxxxxx)
where (ref_4.xxxxxxxx *
-- 2017572725
 ref_4.xxxxxxxx) 
  and (((ref_4.xxxxxxxx XOR
-- 299296727
 ref_4.ttt) 
      and (((ref_4.xxxxxxxx |
-- 718088972
 subq_0.c0) 
          or (ref_4.xxxxxxxx OR
-- 160720214
 (select xxxxxxxx from students3)
              )) 
        and (ref_4.ttt /
-- 1090313984
 VALUES
-- 649364334
(
            ref_4.xxxxxxxx)))) 
    and (ref_4.xxxxxxxx ||
-- 2108082213
 coalesce(subq_0.c0,
        ref_0.student_id2)))