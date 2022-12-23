select  
  case when EXISTS (
      select  
          subq_0.c0 as c0, 
          subq_1.c0 as c1, 
          25 as c2, 
          subq_0.c1 as c3, 
          subq_1.c2 as c4, 
          subq_0.c0 as c5, 
          subq_0.c1 as c6
        from 
          (select  
                ref_4.xxxxxxxx as c0, 
                subq_0.c1 as c1, 
                subq_0.c0 as c2
              from 
                students3 as ref_4
              where subq_0.c0 is NULL) as subq_1
        where EXISTS (
          select  
              (select student_id from students)
                 as c0
            from 
              students3 as ref_5
                inner join students3 as ref_6
                on (ref_5.ttt OR
-- 1725149281
 subq_0.c1)
            where ref_5.ttt ^
-- 1297200982
 subq_1.c0)) then subq_0.c0 else subq_0.c0 end
     as c0
from 
  (select  
        ref_3.student_id3 as c0, 
        ref_2.student_id4 as c1, 
        54 as c2
      from 
        students3 as ref_0
              inner join students as ref_1
              on (ref_0.xxxxxxxx LIKE
-- 592518589
 ref_0.ttt)
            right join students3 as ref_2
            on (ref_0.xxxxxxxx OR
-- 2047144572
 ref_1.student_id3)
          left join students as ref_3
          on (ref_1.student_id3 = ref_3.student_id )
      where VALUES
-- 1577583959
(
          ref_0.ttt) *
-- 1240103994
 ref_0.xxxxxxxx) as subq_0
where subq_0.c0 is not NULL