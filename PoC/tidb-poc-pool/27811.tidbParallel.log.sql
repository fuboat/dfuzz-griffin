select  
  subq_1.c0 as c0, 
  subq_1.c1 as c1
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id2 as c1
        from 
          students as ref_0
        where EXISTS (
          select  
              ref_0.student_id3 as c0
            from 
              students as ref_1
            where ref_0.student_id2 LIKE
-- 402903177
 (select ttt from students3)
                )) as subq_0
    left join (select  
          ref_4.student_id as c0, 
          ref_4.student_id2 as c1, 
          ref_3.xxxxxxxx as c2, 
          ref_2.student_id2 as c3, 
          (select student_id from students)
             as c4, 
          ref_4.student_id as c5, 
          ref_3.student_id4 as c6
        from 
          students as ref_2
              inner join students3 as ref_3
              on (ref_3.ttt is not NULL)
            inner join students as ref_4
            on (ref_2.student_id = ref_4.student_id )
        where ref_3.xxxxxxxx <=
-- 404158660
 ref_3.xxxxxxxx) as subq_1
    on ((EXISTS (
          select  
              subq_1.c2 as c0, 
              subq_0.c1 as c1, 
              subq_0.c0 as c2, 
              subq_1.c2 as c3, 
              (select student_id3 from students)
                 as c4, 
              subq_1.c3 as c5, 
              subq_0.c1 as c6, 
              subq_1.c0 as c7, 
              subq_0.c0 as c8, 
              subq_1.c5 as c9, 
              ref_5.xxxxxxxx as c10, 
              subq_1.c1 as c11
            from 
              students3 as ref_5
            where ref_5.ttt is NULL)) 
        and (((select ttt from students3)
               &&
-- 1194953865
 subq_1.c2) 
          or (null &&
-- 1194953865
 null)))
where (null ||
-- 217871137
 case when subq_1.c4 <
-- 740759355
 subq_1.c2 then case when (1=1) then case when (null MOD
-- 1586903190
 subq_0.c0) 
            or (EXISTS (
              select  
                  subq_0.c1 as c0, 
                  subq_1.c4 as c1, 
                  42 as c2, 
                  ref_6.student_id as c3, 
                  subq_1.c6 as c4, 
                  ref_6.student_id2 as c5, 
                  subq_1.c1 as c6, 
                  subq_1.c3 as c7, 
                  subq_1.c2 as c8
                from 
                  students as ref_6
                where ((EXISTS (
                      select  
                          ref_6.student_id2 as c0, 
                          ref_7.student_id2 as c1
                        from 
                          students as ref_7
                        where ((subq_0.c1 <>
-- 638422090
 null) 
                            and (41 !=
-- 35005211
 subq_1.c2)) 
                          or ((select xxxxxxxx from students3)
                               XOR
-- 1204275569
 (select student_id4 from students3)
                              ))) 
                    and ((1=1))) 
                  and (((null |
-- 358984857
 subq_1.c2) 
                      and (subq_1.c2 &
-- 317097467
 subq_1.c2)) 
                    and ((1<>1))))) then VALUES
-- 883401305
(
            subq_1.c2) else VALUES
-- 883401305
(
            subq_1.c2) end
           else case when (null MOD
-- 1586903190
 subq_0.c0) 
            or (EXISTS (
              select  
                  subq_0.c1 as c0, 
                  subq_1.c4 as c1, 
                  42 as c2, 
                  ref_6.student_id as c3, 
                  subq_1.c6 as c4, 
                  ref_6.student_id2 as c5, 
                  subq_1.c1 as c6, 
                  subq_1.c3 as c7, 
                  subq_1.c2 as c8
                from 
                  students as ref_6
                where ((EXISTS (
                      select  
                          ref_6.student_id2 as c0, 
                          ref_7.student_id2 as c1
                        from 
                          students as ref_7
                        where ((subq_0.c1 <>
-- 638422090
 null) 
                            and (41 !=
-- 35005211
 subq_1.c2)) 
                          or ((select xxxxxxxx from students3)
                               XOR
-- 1204275569
 (select student_id4 from students3)
                              ))) 
                    and ((1=1))) 
                  and (((null |
-- 358984857
 subq_1.c2) 
                      and (subq_1.c2 &
-- 317097467
 subq_1.c2)) 
                    and ((1<>1))))) then VALUES
-- 883401305
(
            subq_1.c2) else VALUES
-- 883401305
(
            subq_1.c2) end
           end
         else case when (1=1) then case when (null MOD
-- 1586903190
 subq_0.c0) 
            or (EXISTS (
              select  
                  subq_0.c1 as c0, 
                  subq_1.c4 as c1, 
                  42 as c2, 
                  ref_6.student_id as c3, 
                  subq_1.c6 as c4, 
                  ref_6.student_id2 as c5, 
                  subq_1.c1 as c6, 
                  subq_1.c3 as c7, 
                  subq_1.c2 as c8
                from 
                  students as ref_6
                where ((EXISTS (
                      select  
                          ref_6.student_id2 as c0, 
                          ref_7.student_id2 as c1
                        from 
                          students as ref_7
                        where ((subq_0.c1 <>
-- 638422090
 null) 
                            and (41 !=
-- 35005211
 subq_1.c2)) 
                          or ((select xxxxxxxx from students3)
                               XOR
-- 1204275569
 (select student_id4 from students3)
                              ))) 
                    and ((1=1))) 
                  and (((null |
-- 358984857
 subq_1.c2) 
                      and (subq_1.c2 &
-- 317097467
 subq_1.c2)) 
                    and ((1<>1))))) then VALUES
-- 883401305
(
            subq_1.c2) else VALUES
-- 883401305
(
            subq_1.c2) end
           else case when (null MOD
-- 1586903190
 subq_0.c0) 
            or (EXISTS (
              select  
                  subq_0.c1 as c0, 
                  subq_1.c4 as c1, 
                  42 as c2, 
                  ref_6.student_id as c3, 
                  subq_1.c6 as c4, 
                  ref_6.student_id2 as c5, 
                  subq_1.c1 as c6, 
                  subq_1.c3 as c7, 
                  subq_1.c2 as c8
                from 
                  students as ref_6
                where ((EXISTS (
                      select  
                          ref_6.student_id2 as c0, 
                          ref_7.student_id2 as c1
                        from 
                          students as ref_7
                        where ((subq_0.c1 <>
-- 638422090
 null) 
                            and (41 !=
-- 35005211
 subq_1.c2)) 
                          or ((select xxxxxxxx from students3)
                               XOR
-- 1204275569
 (select student_id4 from students3)
                              ))) 
                    and ((1=1))) 
                  and (((null |
-- 358984857
 subq_1.c2) 
                      and (subq_1.c2 &
-- 317097467
 subq_1.c2)) 
                    and ((1<>1))))) then VALUES
-- 883401305
(
            subq_1.c2) else VALUES
-- 883401305
(
            subq_1.c2) end
           end
         end
      ) 
  or (((1=1)) 
    or ((1<>1)))