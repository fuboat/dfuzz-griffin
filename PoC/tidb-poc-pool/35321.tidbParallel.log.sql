select  
  (select student_id from students)
     as c0
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.student_id4 as c1
        from 
          students3 as ref_0
        where ref_0.ttt OR
-- 815859315
 ref_0.student_id4) as subq_0
    left join (select  
              ref_1.student_id3 as c0
            from 
              students as ref_1
            where ((select ttt from students3)
                   ||
-- 1561397607
 (select xxxxxxxx from students3)
                  ) 
              and (EXISTS (
                select  
                    ref_2.student_id3 as c0, 
                    ref_2.student_id2 as c1
                  from 
                    students as ref_2
                  where EXISTS (
                    select  
                        ref_2.student_id as c0, 
                        (select student_id2 from students)
                           as c1, 
                        ref_2.student_id2 as c2
                      from 
                        students3 as ref_3
                      where (1<>1))))) as subq_1
        right join students as ref_4
        on (ref_4.student_id2 is NULL)
      left join (select  
              ref_5.student_id2 as c0
            from 
              students as ref_5
            where (null <
-- 356314592
 (select ttt from students3)
                  ) 
              and (ref_5.student_id2 <=
-- 1538044131
 (select ttt from students3)
                  )) as subq_2
        right join students3 as ref_6
        on (ref_6.ttt &&
-- 281844238
 subq_2.c0)
      on (null &&
-- 673424768
 ref_6.ttt)
    on (case when ref_6.xxxxxxxx XOR
-- 1523783727
 ref_6.xxxxxxxx then ref_6.xxxxxxxx else ref_6.xxxxxxxx end
           LIKE
-- 2112778398
 ref_6.xxxxxxxx)
where VALUES
-- 1544183718
(
    subq_2.c0) MOD
-- 2126925575
 subq_0.c0