select  
  (select ttt from students3)
     as c0, 
  subq_1.c6 as c1, 
  subq_1.c2 as c2, 
  subq_1.c2 as c3, 
  (select ttt from students3)
     as c4, 
  subq_1.c2 as c5
from 
  (select  
        subq_0.c5 as c0, 
        subq_0.c7 as c1, 
        subq_0.c9 as c2, 
        subq_0.c0 as c3, 
        subq_0.c7 as c4, 
        case when (EXISTS (
              select  
                  ref_3.student_id3 as c0
                from 
                  students as ref_3
                where EXISTS (
                  select  
                      ref_3.student_id as c0, 
                      ref_3.student_id3 as c1, 
                      ref_4.xxxxxxxx as c2, 
                      ref_3.student_id as c3, 
                      subq_0.c7 as c4
                    from 
                      students3 as ref_4
                    where (1=1)))) 
            or ((1<>1)) then (select student_id2 from students)
             else (select student_id2 from students)
             end
           as c5, 
        subq_0.c6 as c6, 
        subq_0.c8 as c7
      from 
        (select  
              ref_0.student_id as c0, 
              ref_0.student_id as c1, 
              ref_0.student_id2 as c2, 
              ref_0.student_id2 as c3, 
              ref_0.student_id3 as c4, 
              (select ttt from students3)
                 as c5, 
              ref_0.student_id as c6, 
              (select student_id from students)
                 as c7, 
              ref_0.student_id2 as c8, 
              ref_0.student_id3 as c9
            from 
              students as ref_0
            where (null &&
-- 839232294
 null) 
              or (((((select xxxxxxxx from students3)
                         %
-- 1410423037
 null) 
                    or ((select xxxxxxxx from students3)
                         &
-- 1850761330
 null)) 
                  and ((select xxxxxxxx from students3)
                       &
-- 1850761330
 null)) 
                and (EXISTS (
                  select  
                      (select xxxxxxxx from students3)
                         as c0, 
                      (select student_id from students)
                         as c1, 
                      (select student_id from students)
                         as c2, 
                      ref_0.student_id2 as c3, 
                      ref_1.ttt as c4, 
                      ref_1.student_id4 as c5
                    from 
                      students3 as ref_1
                    where EXISTS (
                      select  
                          ref_1.student_id4 as c0, 
                          ref_0.student_id2 as c1, 
                          ref_1.xxxxxxxx as c2, 
                          ref_2.student_id as c3, 
                          ref_0.student_id as c4, 
                          ref_1.student_id4 as c5, 
                          ref_2.student_id2 as c6, 
                          ref_0.student_id2 as c7, 
                          ref_1.student_id4 as c8, 
                          ref_2.student_id3 as c9, 
                          ref_0.student_id as c10, 
                          ref_1.xxxxxxxx as c11
                        from 
                          students as ref_2
                        where (1=1)))))) as subq_0
      where (subq_0.c9 !=
-- 1144797254
 (select xxxxxxxx from students3)
            ) 
        or (subq_0.c8 &
-- 2104896850
 subq_0.c7)) as subq_1
where subq_1.c2 is NULL