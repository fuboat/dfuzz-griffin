select  
  ref_5.student_id4 as c0, 
  subq_0.c0 as c1, 
  ref_6.ttt as c2, 
  ref_9.student_id as c3, 
  ref_9.student_id3 as c4, 
  ref_6.ttt as c5, 
  ref_5.student_id4 as c6, 
  ref_7.student_id4 as c7, 
  22 as c8
from 
  (select  
            ref_0.student_id3 as c0
          from 
            students as ref_0
                left join students as ref_1
                on ((select xxxxxxxx from students3)
                       OR
-- 1809738985
 (select xxxxxxxx from students3)
                      )
              right join students3 as ref_2
              on (EXISTS (
                  select  
                      ref_1.student_id as c0, 
                      ref_2.ttt as c1, 
                      ref_0.student_id as c2, 
                      67 as c3, 
                      ref_0.student_id2 as c4, 
                      ref_2.student_id4 as c5, 
                      ref_2.xxxxxxxx as c6, 
                      ref_1.student_id2 as c7, 
                      ref_2.xxxxxxxx as c8, 
                      ref_2.student_id4 as c9
                    from 
                      students3 as ref_3
                    where ref_3.ttt is NULL))
          where ref_2.xxxxxxxx &&
-- 1198024801
 ref_0.student_id2) as subq_0
      inner join (select  
              ref_4.student_id as c0
            from 
              students as ref_4
            where null XOR
-- 519810318
 ref_4.student_id3) as subq_1
        inner join students3 as ref_5
          inner join students3 as ref_6
            inner join students3 as ref_7
              left join students3 as ref_8
              on (ref_8.xxxxxxxx LIKE
-- 1779037339
 ref_7.student_id4)
            on (ref_7.ttt ||
-- 1868200108
 ref_8.ttt)
          on ((select student_id from students)
                 !=
-- 83716390
 ref_6.ttt)
        on ((1=1))
      on ((((1=1)) 
            or (((select ttt from students3)
                   is not NULL) 
              and (ref_5.xxxxxxxx >
-- 45252191
 ref_6.ttt))) 
          or (ref_7.xxxxxxxx &
-- 297569780
 ref_6.xxxxxxxx))
    right join students as ref_9
    on (MAKEDATE
-- 2098207139
(
          null,
          ref_5.xxxxxxxx) *
-- 1608637282
 ref_7.ttt)
where (((1<>1)) 
    or (VALUES
-- 1336236261
(
        ref_5.ttt) <=
-- 1167059054
 ref_6.xxxxxxxx)) 
  or (ref_5.student_id4 ^
-- 603100422
 (select ttt from students3)
      )