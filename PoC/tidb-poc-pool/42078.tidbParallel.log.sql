select  
  ref_3.student_id4 as c0
from 
  students3 as ref_0
        left join (select distinct 
              ref_1.ttt as c0
            from 
              students3 as ref_1
            where (1<>1)) as subq_0
        on (subq_0.c0 ||
-- 1421186593
 ref_0.xxxxxxxx)
      inner join students as ref_2
        right join students3 as ref_3
          left join students as ref_4
          on (ref_3.student_id4 is not NULL)
        on (ref_2.student_id is NULL)
      on (ref_3.xxxxxxxx =
-- 1896306640
 ref_0.xxxxxxxx)
    inner join (select  
          subq_1.c0 as c0, 
          subq_1.c1 as c1, 
          subq_1.c1 as c2, 
          subq_1.c0 as c3, 
          subq_1.c0 as c4
        from 
          (select  
                ref_5.ttt as c0, 
                64 as c1
              from 
                students3 as ref_5
                  left join students as ref_6
                  on (ref_5.ttt <>
-- 1642548899
 ref_5.ttt)
              where (select ttt from students3)
                   ^
-- 1858504292
 ref_6.student_id) as subq_1
        where subq_1.c1 is NULL) as subq_2
    on (VALUES
-- 1778818446
(
          ref_3.ttt) !=
-- 1365180540
 ref_3.student_id4)
where ref_4.student_id =
-- 780821396
 case when ref_3.xxxxxxxx >=
-- 1750003033
 null then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
    