select  
  (select student_id3 from students)
     as c0, 
  subq_1.c1 as c1, 
  subq_1.c4 as c2
from 
  (select  
        subq_0.c3 as c0, 
        subq_0.c3 as c1, 
        st_multipointfromwkb
-- 1416620946
(
          (select student_id from students)
            ,
          case when EXISTS (
              select  
                  ref_3.student_id3 as c0, 
                  ref_3.student_id3 as c1, 
                  subq_0.c2 as c2, 
                  ref_3.student_id as c3, 
                  subq_0.c0 as c4, 
                  subq_0.c0 as c5, 
                  subq_0.c0 as c6
                from 
                  students as ref_3
                where ref_3.student_id >=
-- 502294103
 (select xxxxxxxx from students3)
                    ) then (select ttt from students3)
               else (select ttt from students3)
               end
            ) as c2, 
        subq_0.c0 as c3, 
        subq_0.c1 as c4, 
        subq_0.c0 as c5
      from 
        (select  
              (select student_id2 from students)
                 as c0, 
              ref_0.student_id4 as c1, 
              13 as c2, 
              ref_0.student_id4 as c3, 
              ref_0.xxxxxxxx as c4
            from 
              students3 as ref_0
            where ((select ttt from students3)
                   LIKE
-- 1767685111
 ref_0.ttt) 
              and (((1=1)) 
                or (((EXISTS (
                      select  
                          ref_1.xxxxxxxx as c0, 
                          ref_1.ttt as c1, 
                          ref_1.xxxxxxxx as c2, 
                          ref_1.ttt as c3, 
                          ref_1.xxxxxxxx as c4, 
                          ref_1.ttt as c5, 
                          ref_0.xxxxxxxx as c6, 
                          ref_1.ttt as c7, 
                          ref_1.xxxxxxxx as c8, 
                          ref_0.xxxxxxxx as c9, 
                          ref_1.ttt as c10, 
                          (select ttt from students3)
                             as c11, 
                          ref_0.xxxxxxxx as c12, 
                          ref_1.ttt as c13, 
                          (select student_id4 from students3)
                             as c14
                        from 
                          students3 as ref_1
                        where EXISTS (
                          select  
                              ref_0.xxxxxxxx as c0, 
                              ref_0.xxxxxxxx as c1, 
                              ref_2.student_id2 as c2
                            from 
                              students as ref_2
                            where ref_0.xxxxxxxx <
-- 1822315306
 ref_1.ttt))) 
                    or (ref_0.ttt /
-- 1920456431
 ref_0.student_id4)) 
                  and ((ref_0.ttt &
-- 1443205885
 ref_0.student_id4) 
                    or ((1<>1)))))) as subq_0
      where ((subq_0.c1 is NULL) 
          or (subq_0.c1 is not NULL)) 
        or ((select xxxxxxxx from students3)
             !=
-- 1794531668
 subq_0.c0)) as subq_1
where case when subq_1.c1 XOR
-- 297546947
 case when ((select xxxxxxxx from students3)
               >
-- 1404259893
 (select xxxxxxxx from students3)
              ) 
          or (null |
-- 115571237
 (select ttt from students3)
              ) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     LIKE
-- 835282488
 null