select  
  ref_0.xxxxxxxx as c0, 
  ref_11.student_id3 as c1
from 
  students3 as ref_0
          left join students3 as ref_1
              right join students3 as ref_2
              on (ref_1.student_id4 &&
-- 1633108117
 ref_1.student_id4)
            inner join students3 as ref_3
            on (ref_1.xxxxxxxx !=
-- 2145174067
 ref_2.student_id4)
          on ((ref_0.ttt AND
-- 1671294892
 ref_0.ttt) 
              and (ref_2.xxxxxxxx is not NULL))
        inner join (select  
              ref_4.student_id as c0, 
              ref_5.student_id2 as c1
            from 
              students as ref_4
                left join students as ref_5
                on ((1=1))
            where EXISTS (
              select  
                  (select ttt from students3)
                     as c0, 
                  ref_6.student_id2 as c1, 
                  ref_5.student_id2 as c2, 
                  ref_5.student_id as c3, 
                  ref_6.student_id3 as c4
                from 
                  students as ref_6
                where ((((select ttt from students3)
                           XOR
-- 993967637
 55) 
                      and (EXISTS (
                        select  
                            ref_6.student_id3 as c0, 
                            ref_6.student_id3 as c1
                          from 
                            students3 as ref_7
                          where ref_7.ttt ||
-- 1502781486
 ref_7.xxxxxxxx))) 
                    or (ref_4.student_id2 LIKE
-- 1219407971
 ref_4.student_id)) 
                  or ((EXISTS (
                      select  
                          ref_8.student_id2 as c0, 
                          ref_6.student_id3 as c1, 
                          ref_4.student_id3 as c2, 
                          ref_4.student_id as c3, 
                          ref_4.student_id as c4, 
                          ref_5.student_id2 as c5, 
                          ref_5.student_id3 as c6, 
                          ref_6.student_id as c7
                        from 
                          students as ref_8
                        where (1<>1))) 
                    and (((1=1)) 
                      or (ref_5.student_id3 is NULL))))) as subq_0
        on (ref_0.student_id4 is not NULL)
      left join students as ref_9
        right join students as ref_10
          left join students as ref_11
          on (null *
-- 1631518149
 (select xxxxxxxx from students3)
                )
        on ((select xxxxxxxx from students3)
               <>
-- 1469262009
 ref_9.student_id3)
      on (ref_3.student_id4 = ref_9.student_id )
    inner join students3 as ref_12
    on (ref_9.student_id |
-- 1344593499
 VALUES
-- 2086888837
(
          ref_10.student_id3))
where ref_12.xxxxxxxx !=
-- 1315634022
 ref_1.xxxxxxxx