select  
  subq_1.c9 as c0
from 
  (select  
        ref_2.student_id4 as c0, 
        19 as c1, 
        subq_0.c1 as c2, 
        subq_0.c0 as c3, 
        ref_1.student_id as c4, 
        ref_2.xxxxxxxx as c5, 
        ref_2.ttt as c6, 
        ref_1.student_id as c7, 
        ref_1.student_id2 as c8, 
        ref_1.student_id3 as c9
      from 
        (select  
                ref_0.xxxxxxxx as c0, 
                ref_0.ttt as c1, 
                ref_0.student_id4 as c2
              from 
                students3 as ref_0
              where ref_0.xxxxxxxx LIKE
-- 1433102829
 ref_0.ttt) as subq_0
          right join students as ref_1
            inner join students3 as ref_2
            on (null !=
-- 596516649
 ref_2.xxxxxxxx)
          on ((1<>1))
      where ref_2.student_id4 AND
-- 1144278050
 ref_1.student_id2) as subq_1
where (((subq_1.c5 |
-- 74552805
 subq_1.c5) 
      or (subq_1.c7 &
-- 752392754
 VALUES
-- 1716727459
(
          subq_1.c3))) 
    or ((1<>1))) 
  or (subq_1.c3 &
-- 1036140795
 case when subq_1.c6 =
-- 1070575321
 case when (select ttt from students3)
               /
-- 1476153275
 subq_1.c8 then subq_1.c2 else subq_1.c2 end
           then subq_1.c7 else subq_1.c7 end
      )