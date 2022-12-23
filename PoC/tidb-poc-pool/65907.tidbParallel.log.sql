select  
  ref_2.student_id3 as c0, 
  ref_9.student_id2 as c1, 
  subq_3.c0 as c2, 
  ref_2.student_id2 as c3, 
  92 as c4, 
  subq_1.c3 as c5
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_0.ttt as c1, 
            ref_0.xxxxxxxx as c2, 
            ref_0.ttt as c3, 
            ref_0.ttt as c4, 
            ref_0.xxxxxxxx as c5, 
            ref_0.xxxxxxxx as c6, 
            ref_0.xxxxxxxx as c7, 
            ref_0.xxxxxxxx as c8, 
            ref_0.student_id4 as c9, 
            ref_0.ttt as c10, 
            ref_0.student_id4 as c11, 
            ref_0.student_id4 as c12, 
            ref_0.student_id4 as c13, 
            ref_0.xxxxxxxx as c14, 
            ref_0.xxxxxxxx as c15, 
            ref_0.ttt as c16, 
            ref_0.ttt as c17, 
            ref_0.xxxxxxxx as c18, 
            ref_0.ttt as c19
          from 
            students3 as ref_0
          where (1<>1)) as subq_0
      right join (select  
            ref_1.ttt as c0, 
            ref_1.ttt as c1, 
            ref_1.xxxxxxxx as c2, 
            ref_1.xxxxxxxx as c3, 
            ref_1.ttt as c4, 
            ref_1.student_id4 as c5, 
            ref_1.ttt as c6, 
            (select student_id3 from students)
               as c7, 
            ref_1.ttt as c8, 
            ref_1.student_id4 as c9, 
            ref_1.ttt as c10, 
            ref_1.student_id4 as c11
          from 
            students3 as ref_1
          where (ref_1.xxxxxxxx is NULL) 
            and ((ref_1.student_id4 <=
-- 157840563
 ref_1.xxxxxxxx) 
              or (ref_1.xxxxxxxx ||
-- 68822516
 ref_1.xxxxxxxx))) as subq_1
      on (subq_0.c19 LIKE
-- 1661625565
 subq_0.c13)
    right join students as ref_2
        left join (select  
              ref_3.student_id4 as c0
            from 
              students3 as ref_3
            where ref_3.ttt %
-- 1813284967
 ref_3.student_id4) as subq_2
        on (ref_2.student_id2 = subq_2.c0 )
      right join (select  
              ref_4.student_id2 as c0
            from 
              students as ref_4
            where ((((select xxxxxxxx from students3)
                       %
-- 1831265917
 (select ttt from students3)
                      ) 
                  or ((EXISTS (
                      select  
                          ref_4.student_id3 as c0, 
                          (select student_id from students)
                             as c1, 
                          (select ttt from students3)
                             as c2
                        from 
                          students3 as ref_5
                        where (EXISTS (
                            select  
                                ref_5.ttt as c0, 
                                ref_5.ttt as c1, 
                                ref_5.student_id4 as c2, 
                                ref_6.student_id as c3, 
                                ref_5.xxxxxxxx as c4, 
                                ref_5.xxxxxxxx as c5, 
                                ref_4.student_id as c6, 
                                ref_5.xxxxxxxx as c7, 
                                ref_6.student_id2 as c8
                              from 
                                students as ref_6
                              where (1=1))) 
                          or (EXISTS (
                            select  
                                ref_5.ttt as c0, 
                                ref_4.student_id2 as c1, 
                                ref_7.student_id2 as c2, 
                                ref_4.student_id2 as c3, 
                                ref_5.ttt as c4, 
                                ref_4.student_id2 as c5, 
                                ref_4.student_id3 as c6, 
                                50 as c7, 
                                ref_4.student_id as c8
                              from 
                                students as ref_7
                              where ref_4.student_id3 =
-- 197629923
 ref_5.ttt)))) 
                    or (null <>
-- 2005385391
 (select xxxxxxxx from students3)
                        ))) 
                or ((1<>1))) 
              or (ref_4.student_id3 ^
-- 404765852
 ref_4.student_id)) as subq_3
        right join (select  
                ref_8.student_id2 as c0
              from 
                students as ref_8
              where (select xxxxxxxx from students3)
                   &&
-- 2112528260
 (select xxxxxxxx from students3)
                  ) as subq_4
          inner join students as ref_9
          on (subq_4.c0 is not NULL)
        on (ref_9.student_id3 OR
-- 1420169790
 null)
      on ((select xxxxxxxx from students3)
             <>
-- 146988668
 null)
    on (subq_1.c8 >=
-- 667495910
 subq_4.c0)
where VALUES
-- 2051150811
(
    subq_0.c18) <=
-- 431212037
 subq_1.c11