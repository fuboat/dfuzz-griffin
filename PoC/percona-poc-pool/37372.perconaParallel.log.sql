select  
  subq_2.c0 as c0, 
  subq_1.c2 as c1
from 
  (select  
          subq_0.c7 as c0, 
          subq_0.c6 as c1, 
          subq_0.c1 as c2, 
          subq_0.c4 as c3, 
          subq_0.c4 as c4, 
          (select student_id4 from students3)
             as c5, 
          case when EXISTS (
              select  
                  subq_0.c0 as c0, 
                  ref_1.student_id as c1
                from 
                  students as ref_1
                where (select xxxxxxxx from students3)
                     |
-- 1471930853
 (select xxxxxxxx from students3)
                    ) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             as c6, 
          subq_0.c7 as c7, 
          subq_0.c2 as c8, 
          subq_0.c6 as c9, 
          subq_0.c4 as c10, 
          subq_0.c2 as c11, 
          subq_0.c2 as c12, 
          subq_0.c3 as c13, 
          subq_0.c6 as c14, 
          subq_0.c6 as c15, 
          subq_0.c0 as c16, 
          (select student_id from students)
             as c17, 
          subq_0.c7 as c18, 
          subq_0.c2 as c19, 
          subq_0.c0 as c20, 
          subq_0.c1 as c21, 
          case when (select ttt from students3)
                 !=
-- 189980118
 (select xxxxxxxx from students3)
                 then subq_0.c0 else subq_0.c0 end
             as c22, 
          subq_0.c6 as c23, 
          45 as c24, 
          subq_0.c7 as c25, 
          subq_0.c7 as c26, 
          subq_0.c4 as c27, 
          subq_0.c7 as c28
        from 
          (select  
                (select student_id3 from students)
                   as c0, 
                ref_0.student_id3 as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id3 as c3, 
                ref_0.student_id3 as c4, 
                ref_0.student_id as c5, 
                ref_0.student_id2 as c6, 
                ref_0.student_id3 as c7
              from 
                students as ref_0
              where ref_0.student_id2 is NULL) as subq_0
        where EXISTS (
          select  
              (select student_id4 from students3)
                 as c0, 
              subq_0.c2 as c1, 
              (select student_id4 from students3)
                 as c2, 
              subq_0.c6 as c3, 
              ref_2.ttt as c4, 
              (select student_id3 from students)
                 as c5
            from 
              students3 as ref_2
            where ref_2.ttt AND
-- 52073101
 ref_2.ttt)) as subq_1
    inner join (select  
          ref_3.student_id4 as c0
        from 
          students3 as ref_3
            left join students as ref_4
            on ((1=1))
        where (ref_4.student_id &
-- 1461151053
 ref_3.xxxxxxxx) 
          or (EXISTS (
            select  
                ref_4.student_id2 as c0, 
                ref_5.ttt as c1, 
                ref_4.student_id3 as c2, 
                ref_4.student_id2 as c3, 
                ref_5.student_id4 as c4, 
                ref_3.student_id4 as c5
              from 
                students3 as ref_5
              where (ref_3.xxxxxxxx &
-- 1715793008
 ref_5.ttt) 
                or (ref_3.student_id4 is NULL)))) as subq_2
    on (subq_1.c22 = subq_2.c0 )
where null &&
-- 1909851083
 subq_1.c12