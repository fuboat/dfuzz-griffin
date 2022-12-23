select  
  CHAR
-- 1891342723
(
    IFNULL
-- 1626870461
(
      (select ttt from students3)
        ,
      (select ttt from students3)
        ),
    64) as c0, 
  subq_0.c0 as c1, 
  subq_1.c2 as c2
from 
  (select  
          ref_4.xxxxxxxx as c0
        from 
          students as ref_0
                left join students3 as ref_1
                  left join students3 as ref_2
                  on (ref_2.xxxxxxxx <
-- 1789376348
 ref_1.student_id4)
                on (ref_2.xxxxxxxx ^
-- 962033002
 ref_2.xxxxxxxx)
              right join students as ref_3
              on ((ref_1.xxxxxxxx is NULL) 
                  and ((ref_1.student_id4 is not NULL) 
                    and (ref_1.student_id4 is NULL)))
            right join students3 as ref_4
            on ((ref_1.student_id4 is not NULL) 
                and (((1=1)) 
                  and (ref_2.xxxxxxxx is NULL)))
        where ref_4.ttt >=
-- 110613202
 ref_0.student_id2) as subq_0
    left join (select  
          ref_5.xxxxxxxx as c0, 
          30 as c1, 
          (select student_id3 from students)
             as c2
        from 
          students3 as ref_5
              right join students as ref_6
              on (((select student_id4 from students3)
                       <=
-- 1590079444
 ref_5.ttt) 
                  or (ref_6.student_id2 |
-- 606199759
 ref_5.student_id4))
            inner join students3 as ref_7
            on (ref_7.student_id4 is not NULL)
        where ((ref_7.ttt ^
-- 864101839
 (select ttt from students3)
                ) 
            and ((ref_5.ttt !=
-- 1957747793
 ref_6.student_id3) 
              or ((1<>1)))) 
          and (EXISTS (
            select  
                ref_5.student_id4 as c0, 
                ref_7.xxxxxxxx as c1, 
                73 as c2, 
                ref_8.xxxxxxxx as c3, 
                ref_7.xxxxxxxx as c4, 
                ref_7.student_id4 as c5, 
                ref_8.student_id4 as c6, 
                ref_5.xxxxxxxx as c7, 
                ref_5.ttt as c8, 
                ref_7.xxxxxxxx as c9
              from 
                students3 as ref_8
              where ref_7.student_id4 *
-- 289700723
 ref_5.ttt))) as subq_1
    on (((select xxxxxxxx from students3)
             &&
-- 524872353
 subq_1.c2) 
        and (subq_0.c0 is NULL))
where (6 LIKE
-- 1722060049
 coalesce(COT
-- 912194650
(
        VALUES
-- 2086888837
(
          subq_0.c0)),
      nullif((select ttt from students3)
          ,
        null))) 
  or (subq_0.c0 is NULL)