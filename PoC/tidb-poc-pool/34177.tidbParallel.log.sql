select  
  ref_3.student_id4 as c0, 
  ref_2.student_id as c1, 
  (select student_id3 from students)
     as c2
from 
  (select  
          ref_0.student_id3 as c0
        from 
          students as ref_0
        where ref_0.student_id2 is NULL) as subq_0
    inner join students as ref_1
      right join students as ref_2
          right join students3 as ref_3
          on (((1=1)) 
              or ((1<>1)))
        right join students as ref_4
        on (ref_3.xxxxxxxx >=
-- 1940717932
 ref_3.ttt)
      on ((EXISTS (
            select  
                67 as c0, 
                39 as c1, 
                (select ttt from students3)
                   as c2, 
                ref_4.student_id2 as c3, 
                ref_4.student_id as c4, 
                ref_1.student_id3 as c5, 
                ref_1.student_id as c6
              from 
                students3 as ref_5
              where ref_5.student_id4 is not NULL)) 
          and (ref_3.ttt <=
-- 347018142
 ref_3.xxxxxxxx))
    on (ref_4.student_id is NULL)
where ref_4.student_id3 /
-- 1533366506
 VALUES
-- 1002100976
(
    ref_3.xxxxxxxx)