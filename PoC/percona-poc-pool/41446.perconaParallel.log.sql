select  
  subq_1.c5 as c0
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2, 
        subq_0.c0 as c3, 
        subq_0.c0 as c4, 
        (select ttt from students3)
           as c5, 
        ST_MPointFromWKB
-- 459330788
(
          case when EXISTS (
              select  
                  ref_2.student_id4 as c0
                from 
                  students3 as ref_2
                where (ref_2.ttt XOR
-- 1870854437
 ref_2.ttt) 
                  or ((subq_0.c0 is not NULL) 
                    or (EXISTS (
                      select  
                          (select ttt from students3)
                             as c0, 
                          ref_3.student_id4 as c1, 
                          ref_3.student_id4 as c2, 
                          subq_0.c0 as c3, 
                          ref_3.xxxxxxxx as c4, 
                          ref_3.xxxxxxxx as c5, 
                          ref_2.xxxxxxxx as c6
                        from 
                          students3 as ref_3
                        where EXISTS (
                          select  
                              ref_2.student_id4 as c0, 
                              ref_3.student_id4 as c1, 
                              ref_4.student_id as c2, 
                              subq_0.c0 as c3, 
                              ref_4.student_id as c4, 
                              ref_3.ttt as c5, 
                              ref_4.student_id as c6, 
                              ref_4.student_id as c7, 
                              ref_2.ttt as c8, 
                              ref_3.student_id4 as c9
                            from 
                              students as ref_4
                            where ref_2.xxxxxxxx &
-- 1533219352
 ref_3.xxxxxxxx))))) then null else null end
            ,
          (select ttt from students3)
            ) as c6
      from 
        (select  
              (select student_id4 from students3)
                 as c0, 
              ref_0.student_id4 as c1
            from 
              students3 as ref_0
                inner join students as ref_1
                on (((1<>1)) 
                    and ((ref_0.ttt <
-- 1394243607
 (select xxxxxxxx from students3)
                          ) 
                      and ((ref_1.student_id3 is not NULL) 
                        and (ref_0.ttt ||
-- 666458869
 ref_0.ttt))))
            where ref_0.ttt %
-- 807377672
 ref_0.xxxxxxxx) as subq_0
      where (select ttt from students3)
           OR
-- 19922479
 (select ttt from students3)
          ) as subq_1
where (((subq_1.c0 %
-- 553899695
 (select xxxxxxxx from students3)
          ) 
      or (subq_1.c0 =
-- 195292524
 case when (1=1) then null else null end
          )) 
    and ((subq_1.c4 XOR
-- 433805855
 subq_1.c0) 
      or (subq_1.c5 is not NULL))) 
  or (subq_1.c4 OR
-- 860152717
 subq_1.c4)