select  
  subq_0.c1 as c0
from 
  (select  
        ref_1.student_id3 as c0, 
        ref_0.student_id4 as c1, 
        ref_3.student_id2 as c2, 
        encode
-- 2020940087
(
          ref_0.ttt,
          ref_9.student_id2) as c3, 
        ref_9.student_id3 as c4
      from 
        students3 as ref_0
            inner join students as ref_1
              inner join students as ref_2
              on ((ref_2.student_id |
-- 1047372231
 null) 
                  or (ref_1.student_id2 <>
-- 2025187190
 ref_2.student_id))
            on (ref_0.ttt !=
-- 1804289383
 ref_0.ttt)
          left join students as ref_3
            inner join students as ref_4
                left join students as ref_5
                  right join students as ref_6
                  on (((select xxxxxxxx from students3)
                           <>
-- 1237379107
 ref_5.student_id2) 
                      and (ref_6.student_id3 <>
-- 260152959
 (select ttt from students3)
                          ))
                on (EXISTS (
                    select  
                        ref_7.student_id3 as c0, 
                        ref_7.student_id2 as c1, 
                        ref_5.student_id3 as c2, 
                        ref_6.student_id2 as c3, 
                        ref_7.student_id3 as c4, 
                        ref_5.student_id3 as c5, 
                        ref_6.student_id2 as c6, 
                        ref_6.student_id as c7, 
                        ref_7.student_id as c8, 
                        ref_4.student_id2 as c9, 
                        ref_6.student_id as c10, 
                        (select xxxxxxxx from students3)
                           as c11, 
                        ref_6.student_id as c12, 
                        ref_4.student_id3 as c13, 
                        ref_4.student_id3 as c14, 
                        ref_7.student_id2 as c15, 
                        ref_7.student_id2 as c16, 
                        ref_7.student_id2 as c17, 
                        ref_4.student_id as c18, 
                        ref_7.student_id3 as c19, 
                        ref_4.student_id as c20, 
                        ref_6.student_id as c21, 
                        ref_6.student_id3 as c22
                      from 
                        students as ref_7
                      where ((ref_7.student_id2 is NULL) 
                          or (ref_5.student_id2 is NULL)) 
                        and ((select xxxxxxxx from students3)
                             MOD
-- 2137390358
 null)))
              left join students as ref_8
                inner join students as ref_9
                on ((select xxxxxxxx from students3)
                       =
-- 155789224
 ref_9.student_id3)
              on (ref_5.student_id = ref_8.student_id )
            on (null >
-- 630668850
 ref_9.student_id3)
          on ((ref_0.xxxxxxxx |
-- 606199759
 ref_0.xxxxxxxx) 
              or (ref_0.ttt >=
-- 213801961
 ref_3.student_id3))
      where ((ref_0.ttt OR
-- 1707056552
 ref_2.student_id3) 
          or (ref_5.student_id2 is not NULL)) 
        and ((EXISTS (
            select  
                ref_3.student_id as c0, 
                ref_10.xxxxxxxx as c1, 
                ref_11.student_id3 as c2
              from 
                students3 as ref_10
                  inner join students as ref_11
                  on (((1<>1)) 
                      or (((1<>1)) 
                        and (ref_1.student_id is NULL)))
              where (ref_10.xxxxxxxx >=
-- 150517567
 (select xxxxxxxx from students3)
                    ) 
                or (ref_0.xxxxxxxx LIKE
-- 1503885238
 ref_6.student_id))) 
          and ((1=1)))) as subq_0
where JSON_VALID
-- 2100598388
(
    ADDDATE
-- 1630387677
(
      MONTH
-- 813592586
(
        VALUES
-- 1791559189
(
          subq_0.c2)),
      subq_0.c2)) >
-- 2006811972
 case when subq_0.c0 *
-- 990892921
 case when subq_0.c2 |
-- 1047372231
 case when (select xxxxxxxx from students3)
                 ^
-- 1452888574
 null then (select ttt from students3)
               else (select ttt from students3)
               end
             then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         then case when subq_0.c2 is NULL then coalesce(null,
        null) else coalesce(null,
        null) end
       else case when subq_0.c2 is NULL then coalesce(null,
        null) else coalesce(null,
        null) end
       end
    