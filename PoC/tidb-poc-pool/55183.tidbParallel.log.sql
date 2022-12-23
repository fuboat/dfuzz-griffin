select  
  ref_0.student_id2 as c0, 
  ref_4.student_id3 as c1, 
  case when EXISTS (
      select  
          ref_3.student_id as c0, 
          ref_7.student_id4 as c1, 
          ref_1.student_id2 as c2, 
          ref_4.student_id2 as c3, 
          ref_2.ttt as c4, 
          ref_5.student_id2 as c5, 
          78 as c6, 
          ref_6.xxxxxxxx as c7, 
          ref_7.student_id4 as c8, 
          ref_1.student_id2 as c9, 
          ref_0.student_id2 as c10, 
          ref_3.student_id3 as c11, 
          ref_3.student_id2 as c12, 
          (select ttt from students3)
             as c13, 
          ref_4.student_id3 as c14, 
          ref_1.student_id3 as c15, 
          ref_1.student_id2 as c16, 
          88 as c17
        from 
          students3 as ref_6
            inner join students3 as ref_7
            on ((ref_7.ttt <>
-- 197629923
 ref_6.xxxxxxxx) 
                and (ref_6.xxxxxxxx is NULL))
        where ((ref_3.student_id3 is NULL) 
            and (((ref_6.ttt MOD
-- 990608995
 ref_6.student_id4) 
                and (ref_3.student_id3 is NULL)) 
              or ((1<>1)))) 
          or (ref_0.student_id3 ||
-- 1576223060
 ref_6.ttt)) then case when (select ttt from students3)
           /
-- 1653567869
 ref_2.ttt then STR_TO_DATE
-- 897952628
(
        ref_3.student_id2,
        ref_2.xxxxxxxx) else STR_TO_DATE
-- 897952628
(
        ref_3.student_id2,
        ref_2.xxxxxxxx) end
       else case when (select ttt from students3)
           /
-- 1653567869
 ref_2.ttt then STR_TO_DATE
-- 897952628
(
        ref_3.student_id2,
        ref_2.xxxxxxxx) else STR_TO_DATE
-- 897952628
(
        ref_3.student_id2,
        ref_2.xxxxxxxx) end
       end
     as c2, 
  ref_0.student_id2 as c3, 
  ref_5.student_id2 as c4, 
  ref_2.xxxxxxxx as c5, 
  ref_2.ttt as c6, 
  ref_0.student_id2 as c7, 
  ref_1.student_id2 as c8, 
  ref_2.xxxxxxxx as c9, 
  nullif(case when (ref_5.student_id OR
-- 322232273
 ref_2.ttt) 
        or (ref_0.student_id is not NULL) then ref_4.student_id3 else ref_4.student_id3 end
      ,
    ref_4.student_id) as c10
from 
  students as ref_0
    inner join students as ref_1
        inner join students3 as ref_2
            inner join students as ref_3
            on ((ref_2.xxxxxxxx >=
-- 232103654
 ref_2.xxxxxxxx) 
                or (ref_2.ttt <
-- 2060563645
 ref_2.ttt))
          right join students as ref_4
          on (ref_4.student_id2 <
-- 1017309884
 ref_3.student_id2)
        on ((1<>1))
      left join students as ref_5
      on ((1=1))
    on (ref_4.student_id2 is not NULL)
where AES_ENCRYPT
-- 1502750887
(
    ref_2.xxxxxxxx,
    ref_2.xxxxxxxx) /
-- 896179453
 VALUES
-- 322959500
(
    ref_2.xxxxxxxx)