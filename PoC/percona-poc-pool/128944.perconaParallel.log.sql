select  
  subq_2.c10 as c0
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.student_id4 as c1, 
          ref_0.ttt as c2, 
          ref_2.student_id3 as c3
        from 
          students3 as ref_0
              inner join students as ref_1
              on (ref_1.student_id2 is NULL)
            inner join students as ref_2
            on (ref_0.xxxxxxxx MOD
-- 1771904589
 ref_2.student_id3)
        where EXISTS (
          select  
              ref_1.student_id as c0, 
              ref_2.student_id3 as c1, 
              ref_2.student_id3 as c2, 
              ref_2.student_id2 as c3, 
              ref_1.student_id as c4, 
              ref_3.student_id4 as c5
            from 
              students3 as ref_3
            where (ref_0.xxxxxxxx LIKE
-- 1819446533
 ref_0.xxxxxxxx) 
              and ((select ttt from students3)
                   |
-- 151318990
 ref_3.ttt))) as subq_0
    left join (select  
          subq_1.c1 as c0, 
          subq_1.c2 as c1, 
          subq_1.c0 as c2, 
          subq_1.c1 as c3, 
          case when (((1<>1)) 
                or (EXISTS (
                  select  
                      ref_5.xxxxxxxx as c0, 
                      ref_5.xxxxxxxx as c1
                    from 
                      students3 as ref_5
                    where subq_1.c0 !=
-- 1727995704
 ref_5.xxxxxxxx))) 
              or ((select xxxxxxxx from students3)
                   LIKE
-- 839174210
 (select student_id4 from students3)
                  ) then 94 else 94 end
             as c4, 
          subq_1.c1 as c5, 
          subq_1.c1 as c6, 
          subq_1.c1 as c7, 
          subq_1.c2 as c8, 
          subq_1.c2 as c9, 
          subq_1.c2 as c10
        from 
          (select  
                (select xxxxxxxx from students3)
                   as c0, 
                ref_4.xxxxxxxx as c1, 
                ref_4.xxxxxxxx as c2
              from 
                students3 as ref_4
              where ref_4.student_id4 >=
-- 61402681
 ref_4.ttt) as subq_1
        where 96 %
-- 1502675052
 subq_1.c0) as subq_2
    on (EXISTS (
        select  
            (select student_id from students)
               as c0, 
            ref_6.student_id4 as c1, 
            subq_2.c0 as c2, 
            subq_0.c2 as c3, 
            ref_6.ttt as c4, 
            ref_6.xxxxxxxx as c5, 
            subq_2.c10 as c6, 
            (select student_id3 from students)
               as c7, 
            (select student_id2 from students)
               as c8, 
            ref_6.ttt as c9, 
            ref_6.ttt as c10, 
            33 as c11, 
            subq_2.c0 as c12, 
            subq_2.c10 as c13, 
            ref_6.ttt as c14, 
            (select student_id from students)
               as c15, 
            ref_6.xxxxxxxx as c16, 
            subq_0.c3 as c17
          from 
            students3 as ref_6
          where ref_6.xxxxxxxx <>
-- 1296171169
 subq_0.c0))
where subq_0.c1 is not NULL