select  
  REVERSE
-- 1359288777
(
    (select ttt from students3)
      ) as c0, 
  SECOND
-- 601178665
(
    null) as c1, 
  subq_3.c0 as c2, 
  subq_3.c1 as c3
from 
  (select  
              ref_0.student_id3 as c0, 
              ref_0.student_id3 as c1
            from 
              students as ref_0
            where (select xxxxxxxx from students3)
                 <=
-- 1286236129
 ref_0.student_id) as subq_0
        inner join (select  
              (select student_id from students)
                 as c0, 
              ref_1.student_id2 as c1, 
              ref_1.student_id2 as c2, 
              ref_1.student_id2 as c3, 
              ref_1.student_id3 as c4, 
              ref_1.student_id as c5
            from 
              students as ref_1
            where (select ttt from students3)
                 ^
-- 2005944460
 (select ttt from students3)
                ) as subq_1
        on (((select student_id4 from students3)
                 >
-- 2123100731
 subq_1.c0) 
            or ((((1<>1)) 
                or ((subq_0.c0 is not NULL) 
                  or (subq_0.c0 is NULL))) 
              or (subq_1.c2 is not NULL)))
      right join (select  
            ref_2.student_id as c0, 
            ref_2.student_id2 as c1, 
            ref_2.student_id3 as c2, 
            ref_2.student_id3 as c3, 
            ref_2.student_id as c4, 
            ref_2.student_id3 as c5, 
            ref_2.student_id3 as c6, 
            ref_2.student_id as c7, 
            ref_2.student_id2 as c8, 
            ref_2.student_id3 as c9, 
            51 as c10, 
            ref_2.student_id as c11, 
            ref_2.student_id as c12, 
            ref_2.student_id2 as c13, 
            ref_2.student_id3 as c14, 
            ref_2.student_id as c15, 
            ref_2.student_id2 as c16, 
            ref_2.student_id as c17, 
            ref_2.student_id2 as c18, 
            (select student_id from students)
               as c19, 
            (select student_id from students)
               as c20, 
            ref_2.student_id3 as c21, 
            ref_2.student_id3 as c22, 
            ref_2.student_id as c23, 
            ref_2.student_id3 as c24, 
            ref_2.student_id3 as c25, 
            ref_2.student_id3 as c26, 
            ref_2.student_id2 as c27, 
            ref_2.student_id2 as c28, 
            ref_2.student_id as c29, 
            62 as c30, 
            ref_2.student_id3 as c31, 
            ref_2.student_id as c32, 
            ref_2.student_id as c33
          from 
            students as ref_2
          where EXISTS (
            select  
                ref_3.student_id4 as c0, 
                ref_3.student_id4 as c1, 
                (select ttt from students3)
                   as c2, 
                (select ttt from students3)
                   as c3, 
                ref_2.student_id2 as c4, 
                ref_2.student_id as c5, 
                ref_3.xxxxxxxx as c6, 
                ref_2.student_id2 as c7, 
                ref_2.student_id3 as c8, 
                ref_3.student_id4 as c9, 
                ref_2.student_id as c10, 
                ref_3.xxxxxxxx as c11, 
                46 as c12, 
                ref_2.student_id as c13, 
                ref_2.student_id3 as c14, 
                ref_2.student_id2 as c15, 
                ref_2.student_id as c16, 
                ref_2.student_id3 as c17, 
                ref_3.ttt as c18, 
                ref_3.student_id4 as c19, 
                ref_3.student_id4 as c20, 
                ref_3.ttt as c21
              from 
                students3 as ref_3
              where EXISTS (
                select  
                    ref_2.student_id3 as c0, 
                    ref_3.xxxxxxxx as c1, 
                    ref_2.student_id3 as c2, 
                    ref_4.student_id2 as c3, 
                    ref_4.student_id as c4, 
                    ref_4.student_id3 as c5, 
                    ref_4.student_id2 as c6
                  from 
                    students as ref_4
                  where (ref_2.student_id ^
-- 1819919772
 ref_3.ttt) 
                    or (ref_3.ttt /
-- 1676267480
 ref_3.xxxxxxxx)))) as subq_2
      on (null &
-- 1941754140
 (select xxxxxxxx from students3)
            )
    left join (select  
            ref_5.student_id3 as c0, 
            ref_5.student_id as c1, 
            ref_5.student_id2 as c2
          from 
            students as ref_5
          where (null |
-- 1183874026
 (select ttt from students3)
                ) 
            and ((ref_5.student_id3 is NULL) 
              and (null AND
-- 1429696174
 null))) as subq_3
      inner join (select  
            ref_8.student_id2 as c0
          from 
            students3 as ref_6
                inner join students3 as ref_7
                on ((1<>1))
              right join students as ref_8
              on (ref_7.xxxxxxxx <>
-- 573401868
 ref_8.student_id3)
          where ref_6.student_id4 is not NULL) as subq_4
      on ((null XOR
-- 1351049773
 subq_4.c0) 
          and ((select xxxxxxxx from students3)
               =
-- 1906705458
 (select ttt from students3)
              ))
    on (subq_1.c2 = subq_4.c0 )
where case when ((subq_4.c0 is NULL) 
        or (subq_0.c0 is not NULL)) 
      and (subq_1.c0 |
-- 808697565
 VALUES
-- 1238386917
(
          subq_1.c0)) then case when (select ttt from students3)
           LIKE
-- 494106348
 subq_3.c2 then nullif((select ttt from students3)
          ,
        (select ttt from students3)
          ) else nullif((select ttt from students3)
          ,
        (select ttt from students3)
          ) end
       else case when (select ttt from students3)
           LIKE
-- 494106348
 subq_3.c2 then nullif((select ttt from students3)
          ,
        (select ttt from students3)
          ) else nullif((select ttt from students3)
          ,
        (select ttt from students3)
          ) end
       end
     OR
-- 1765097602
 subq_2.c29