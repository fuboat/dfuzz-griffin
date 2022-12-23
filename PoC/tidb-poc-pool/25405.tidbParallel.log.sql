select  
  subq_0.c1 as c0, 
  nullif(case when subq_1.c4 LIKE
-- 1328104339
 subq_0.c0 then (select student_id4 from students3)
         else (select student_id4 from students3)
         end
      ,
    subq_0.c2) as c1
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2
        from 
          students as ref_0
        where EXISTS (
          select  
              44 as c0, 
              ref_0.student_id3 as c1, 
              ref_0.student_id2 as c2, 
              ref_1.student_id4 as c3, 
              ref_0.student_id3 as c4, 
              ref_0.student_id3 as c5, 
              ref_1.student_id4 as c6, 
              ref_0.student_id2 as c7, 
              ref_1.student_id4 as c8, 
              97 as c9
            from 
              students3 as ref_1
            where ref_1.ttt is not NULL)) as subq_0
    left join (select  
          ref_5.xxxxxxxx as c0, 
          47 as c1, 
          JSON_EXTRACT
-- 1112087195
(
            ref_3.student_id,
            ref_5.ttt) as c2, 
          ref_5.ttt as c3, 
          ref_6.student_id2 as c4, 
          ref_2.student_id2 as c5, 
          (select student_id4 from students3)
             as c6, 
          ref_3.student_id2 as c7, 
          ref_6.student_id2 as c8, 
          ref_3.student_id as c9, 
          ref_4.student_id2 as c10
        from 
          students as ref_2
                  inner join students as ref_3
                  on (((1=1)) 
                      or ((1<>1)))
                inner join students as ref_4
                on ((1<>1))
              right join students3 as ref_5
              on (ref_3.student_id3 is not NULL)
            inner join students as ref_6
            on ((1=1))
        where ref_4.student_id2 |
-- 2073785404
 ref_6.student_id) as subq_1
    on (case when subq_0.c0 is NULL then subq_0.c1 else subq_0.c1 end
           is NULL)
where VALUES
-- 420544861
(
    subq_1.c0) MOD
-- 847228023
 subq_1.c0