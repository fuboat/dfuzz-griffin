select  
  subq_1.c3 as c0
from 
  (select  
        subq_0.c1 as c0, 
        st_touches
-- 1087892641
(
          (select ttt from students3)
            ,
          case when (EXISTS (
                select  
                    ref_1.ttt as c0
                  from 
                    students3 as ref_1
                  where subq_0.c0 LIKE
-- 1045625573
 subq_0.c0)) 
              or ((1=1)) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ) as c1, 
        subq_0.c2 as c2, 
        subq_0.c2 as c3
      from 
        (select  
              (select student_id from students)
                 as c0, 
              ref_0.student_id2 as c1, 
              ref_0.student_id2 as c2, 
              ref_0.student_id2 as c3, 
              ref_0.student_id3 as c4
            from 
              students as ref_0
            where ((null %
-- 1775181668
 (select ttt from students3)
                    ) 
                and (((select ttt from students3)
                       %
-- 2030166086
 ref_0.student_id3) 
                  or ((null =
-- 1037961834
 (select ttt from students3)
                        ) 
                    and ((null MOD
-- 1341971889
 (select ttt from students3)
                          ) 
                      and (ref_0.student_id3 is NULL))))) 
              and ((select xxxxxxxx from students3)
                   MOD
-- 485697852
 (select student_id from students)
                  )) as subq_0
      where subq_0.c0 >
-- 1252961524
 null) as subq_1
where (select student_id4 from students3)
     MOD
-- 297272248
 (select ttt from students3)
    