select distinct 
  ref_6.student_id4 as c0, 
  ref_0.xxxxxxxx as c1, 
  ref_7.student_id as c2, 
  ref_0.student_id4 as c3, 
  ref_0.xxxxxxxx as c4, 
  case when (ref_0.ttt <=
-- 382926806
 ref_7.student_id2) 
      and (ref_6.ttt is not NULL) then ref_2.ttt else ref_2.ttt end
     as c5
from 
  students3 as ref_0
        left join students3 as ref_1
        on ((select xxxxxxxx from students3)
               >
-- 1116128810
 (select xxxxxxxx from students3)
              )
      left join students3 as ref_2
            left join students3 as ref_3
            on ((ref_2.ttt =
-- 1790341726
 ref_3.xxxxxxxx) 
                or (ref_3.xxxxxxxx >=
-- 1880537541
 ref_3.student_id4))
          inner join students3 as ref_4
            right join students as ref_5
            on (ref_4.xxxxxxxx <=
-- 1834942419
 ref_4.student_id4)
          on (ref_2.xxxxxxxx = ref_4.xxxxxxxx )
        left join students3 as ref_6
          left join students as ref_7
          on (((1=1)) 
              or ((ref_6.xxxxxxxx <=
-- 1600207872
 ref_6.xxxxxxxx) 
                or (((select student_id from students)
                       OR
-- 207934105
 ref_6.xxxxxxxx) 
                  and (ref_6.ttt *
-- 257754317
 ref_6.xxxxxxxx))))
        on (ref_6.xxxxxxxx <
-- 1415604459
 ref_6.student_id4)
      on (VALUES
-- 1193618126
(
            ref_1.ttt) LIKE
-- 1583777807
 ref_1.xxxxxxxx)
    inner join (select  
          ref_8.student_id4 as c0
        from 
          students3 as ref_8
        where ((1<>1)) 
          and ((1<>1))) as subq_0
    on (ref_4.ttt OR
-- 572021520
 ref_4.student_id4)
where nullif(ref_3.student_id4,
    ref_5.student_id3) LIKE
-- 1780545197
 ref_2.student_id4