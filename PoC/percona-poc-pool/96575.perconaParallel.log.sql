select  
  (select xxxxxxxx from students3)
     as c0
from 
  students3 as ref_0
    inner join (select  
          subq_0.c0 as c0, 
          subq_0.c0 as c1, 
          subq_0.c0 as c2, 
          st_geomfromwkb
-- 1292040105
(
            (select ttt from students3)
              ,
            subq_0.c0) as c3, 
          39 as c4, 
          subq_0.c0 as c5, 
          subq_0.c0 as c6, 
          case when ((1<>1)) 
              or (EXISTS (
                select  
                    subq_0.c0 as c0
                  from 
                    students3 as ref_2
                  where ref_2.ttt ||
-- 150146642
 ref_2.student_id4)) then (select student_id3 from students)
               else (select student_id3 from students)
               end
             as c7, 
          subq_0.c0 as c8, 
          subq_0.c0 as c9
        from 
          (select  
                (select xxxxxxxx from students3)
                   as c0
              from 
                students as ref_1
              where (select ttt from students3)
                   %
-- 1365074076
 null) as subq_0
        where EXISTS (
          select  
              ref_3.student_id4 as c0, 
              ref_3.student_id4 as c1, 
              ref_3.xxxxxxxx as c2
            from 
              students3 as ref_3
                right join students as ref_4
                on (ref_3.student_id4 = ref_4.student_id )
            where (1<>1))) as subq_1
    on (subq_1.c3 is NULL)
where subq_1.c8 >
-- 129799201
 subq_1.c6