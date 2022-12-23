select  
  subq_1.c0 as c0, 
  subq_1.c0 as c1, 
  subq_0.c6 as c2, 
  subq_0.c6 as c3, 
  case when ((subq_1.c1 is NULL) 
        and ((select ttt from students3)
             AND
-- 661761152
 subq_0.c4)) 
      and (EXISTS (
        select  
            ref_5.student_id3 as c0, 
            ref_4.student_id2 as c1, 
            subq_0.c5 as c2, 
            subq_0.c6 as c3, 
            subq_1.c1 as c4, 
            ref_5.student_id as c5, 
            ref_5.student_id as c6, 
            subq_1.c0 as c7
          from 
            students as ref_4
              left join students as ref_5
              on ((((select ttt from students3)
                         LIKE
-- 1722060049
 (select xxxxxxxx from students3)
                        ) 
                    or (((select ttt from students3)
                           <=
-- 1308044878
 subq_0.c7) 
                      and (EXISTS (
                        select  
                            subq_0.c5 as c0, 
                            ref_5.student_id as c1, 
                            subq_1.c1 as c2, 
                            ref_6.student_id3 as c3, 
                            subq_0.c5 as c4, 
                            ref_5.student_id as c5, 
                            ref_5.student_id as c6
                          from 
                            students as ref_6
                          where EXISTS (
                            select  
                                ref_7.student_id4 as c0
                              from 
                                students3 as ref_7
                              where ref_7.xxxxxxxx OR
-- 37487770
 ref_7.ttt))))) 
                  or (ref_5.student_id2 <=
-- 1402586708
 null))
          where 73 AND
-- 496060028
 ref_4.student_id2)) then (select student_id3 from students)
       else (select student_id3 from students)
       end
     as c4, 
  subq_0.c7 as c5, 
  subq_1.c1 as c6
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id3 as c1, 
          JSON_KEYS
-- 1573715235
(
            (select ttt from students3)
              ,
            null) as c2, 
          case when (1<>1) then ref_0.student_id else ref_0.student_id end
             as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id3 as c7
        from 
          students as ref_0
        where ref_0.student_id is not NULL) as subq_0
    right join (select  
          ref_2.student_id as c0, 
          24 as c1
        from 
          students3 as ref_1
              right join students as ref_2
              on (((ref_1.xxxxxxxx ||
-- 1269400346
 ref_1.ttt) 
                    or (ref_1.ttt =
-- 382697713
 ref_1.ttt)) 
                  and ((ref_1.xxxxxxxx LIKE
-- 337453826
 ref_1.xxxxxxxx) 
                    and (ref_1.xxxxxxxx >
-- 1857962504
 63)))
            right join students3 as ref_3
            on (((1<>1)) 
                and ((((1=1)) 
                    or ((ref_3.xxxxxxxx |
-- 937558955
 ref_2.student_id2) 
                      and (ref_1.xxxxxxxx =
-- 711645630
 ref_1.ttt))) 
                  or ((ref_2.student_id3 %
-- 149798315
 ref_1.ttt) 
                    and ((ref_1.xxxxxxxx >=
-- 739273303
 (select xxxxxxxx from students3)
                          ) 
                      or (((1<>1)) 
                        or (ref_3.student_id4 &&
-- 1947346619
 ref_3.ttt))))))
        where ref_1.ttt LIKE
-- 1144522535
 ref_1.ttt) as subq_1
    on ((((select xxxxxxxx from students3)
               ^
-- 371653516
 (select ttt from students3)
              ) 
          and ((null |
-- 937558955
 subq_0.c0) 
            and (null &&
-- 1600028624
 null))) 
        or (subq_0.c2 |
-- 991810563
 (select xxxxxxxx from students3)
            ))
where null %
-- 135497281
 case when subq_0.c7 is NULL then case when case when (select xxxxxxxx from students3)
               <>
-- 995706887
 null then case when (select xxxxxxxx from students3)
                 <=
-- 707900973
 subq_0.c1 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when (select xxxxxxxx from students3)
                 <=
-- 707900973
 subq_0.c1 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
           !=
-- 336465782
 (select ttt from students3)
           then VALUES
-- 311524657
(
        subq_1.c1) else VALUES
-- 311524657
(
        subq_1.c1) end
       else case when case when (select xxxxxxxx from students3)
               <>
-- 995706887
 null then case when (select xxxxxxxx from students3)
                 <=
-- 707900973
 subq_0.c1 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when (select xxxxxxxx from students3)
                 <=
-- 707900973
 subq_0.c1 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
           !=
-- 336465782
 (select ttt from students3)
           then VALUES
-- 311524657
(
        subq_1.c1) else VALUES
-- 311524657
(
        subq_1.c1) end
       end
    