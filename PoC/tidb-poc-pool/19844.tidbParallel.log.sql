select  
  ref_4.student_id3 as c0, 
  ref_3.student_id2 as c1, 
  case when null =
-- 1896306640
 repeat
-- 2040910276
(
        JSON_KEYS
-- 1026253510
(
          (select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ),
        ref_4.student_id3) then ref_4.student_id2 else ref_4.student_id2 end
     as c2, 
  subq_0.c0 as c3
from 
  students as ref_0
          inner join students as ref_1
          on ((select xxxxxxxx from students3)
                 /
-- 1909002904
 ref_0.student_id3)
        inner join students as ref_2
          inner join students as ref_3
          on ((select ttt from students3)
                 |
-- 586235379
 null)
        on (ref_0.student_id2 &
-- 1411549676
 (select xxxxxxxx from students3)
              )
      left join students as ref_4
      on (ref_2.student_id = ref_4.student_id )
    inner join students as ref_5
      inner join (select  
            ref_6.student_id3 as c0
          from 
            students as ref_6
              right join students3 as ref_7
                inner join students3 as ref_8
                on (ref_7.ttt <=
-- 1977648522
 ref_8.xxxxxxxx)
              on ((ref_8.ttt %
-- 608413784
 ref_7.xxxxxxxx) 
                  or (ref_8.xxxxxxxx ^
-- 2073785404
 ref_8.student_id4))
          where ref_7.ttt <>
-- 1642548899
 ref_7.ttt) as subq_0
      on ((select ttt from students3)
             &&
-- 959997301
 ref_5.student_id2)
    on ((VALUES
-- 30817357
(
            ref_0.student_id) MOD
-- 410409117
 (select ttt from students3)
            ) 
        or (((subq_0.c0 is NULL) 
            and ((1<>1))) 
          or (null MOD
-- 1175526309
 ref_3.student_id2)))
where ref_0.student_id <>
-- 1069755936
 ref_4.student_id