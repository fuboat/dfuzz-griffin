select  
  subq_1.c0 as c0, 
  ref_2.ttt as c1, 
  ref_2.student_id4 as c2
from 
  (select  
              ref_1.student_id as c0
            from 
              students3 as ref_0
                right join students as ref_1
                on (ref_0.student_id4 = ref_1.student_id )
            where null >=
-- 1882746508
 ref_0.student_id4) as subq_0
        left join students3 as ref_2
        on (subq_0.c0 is not NULL)
      right join (select  
            ref_3.student_id as c0, 
            ref_3.student_id3 as c1
          from 
            students as ref_3
          where ref_3.student_id3 is NULL) as subq_1
      on (((select ttt from students3)
               %
-- 588171825
 (select student_id4 from students3)
              ) 
          and ((1<>1)))
    left join (select  
          case when (EXISTS (
                select  
                    subq_2.c0 as c0, 
                    100 as c1, 
                    subq_2.c0 as c2
                  from 
                    students3 as ref_7
                  where (select xxxxxxxx from students3)
                       <
-- 1992898599
 subq_2.c0)) 
              or ((1=1)) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             as c0, 
          (select student_id from students)
             as c1, 
          subq_2.c0 as c2, 
          subq_2.c0 as c3, 
          subq_2.c0 as c4, 
          subq_2.c0 as c5, 
          subq_2.c0 as c6
        from 
          (select  
                (select student_id2 from students)
                   as c0
              from 
                students as ref_4
                  right join students3 as ref_5
                  on ((EXISTS (
                        select  
                            ref_4.student_id as c0, 
                            ref_5.student_id4 as c1, 
                            ref_6.xxxxxxxx as c2, 
                            ref_6.xxxxxxxx as c3, 
                            ref_6.student_id4 as c4, 
                            ref_5.ttt as c5, 
                            ref_4.student_id as c6, 
                            ref_4.student_id2 as c7
                          from 
                            students3 as ref_6
                          where (1<>1))) 
                      or (ref_5.ttt =
-- 1685813377
 ref_5.xxxxxxxx))
              where ref_5.xxxxxxxx |
-- 44158343
 ref_4.student_id3) as subq_2
        where subq_2.c0 is not NULL) as subq_3
    on ((((ref_2.ttt >=
-- 817504517
 ref_2.ttt) 
            or (ref_2.xxxxxxxx <>
-- 696733238
 ref_2.ttt)) 
          or (subq_0.c0 is NULL)) 
        and ((subq_1.c1 is NULL) 
          and (EXISTS (
            select  
                subq_1.c1 as c0, 
                subq_1.c0 as c1, 
                subq_0.c0 as c2, 
                subq_1.c0 as c3
              from 
                students as ref_8
              where ref_2.xxxxxxxx is not NULL))))
where subq_1.c1 /
-- 1391083167
 ref_2.ttt