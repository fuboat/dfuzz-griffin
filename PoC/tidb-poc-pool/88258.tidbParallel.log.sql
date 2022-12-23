select  
  ref_5.student_id2 as c0, 
  case when ((select student_id from students)
           ^
-- 738393740
 IFNULL
-- 1654844049
(
          ref_2.xxxxxxxx,
          ref_1.ttt)) 
      and (ref_3.student_id ^
-- 738393740
 subq_0.c1) then ref_4.student_id3 else ref_4.student_id3 end
     as c1, 
  (select xxxxxxxx from students3)
     as c2, 
  ref_6.student_id3 as c3
from 
  students3 as ref_0
    right join students3 as ref_1
          right join students3 as ref_2
            right join students as ref_3
              left join students as ref_4
                inner join students as ref_5
                  right join students as ref_6
                  on (null ^
-- 962033002
 null)
                on ((select xxxxxxxx from students3)
                       <
-- 654887343
 ref_6.student_id2)
              on (ref_5.student_id <=
-- 552473416
 (select ttt from students3)
                    )
            on (ref_2.ttt <=
-- 434248626
 (select xxxxxxxx from students3)
                  )
          on (ref_1.student_id4 = ref_6.student_id )
        left join (select  
              ref_7.student_id2 as c0, 
              97 as c1
            from 
              students as ref_7
            where (select xxxxxxxx from students3)
                 >=
-- 1750003033
 (select xxxxxxxx from students3)
                ) as subq_0
        on (ref_6.student_id2 is NULL)
      inner join (select  
            ref_8.student_id4 as c0, 
            ref_8.ttt as c1, 
            ref_8.student_id4 as c2
          from 
            students3 as ref_8
          where EXISTS (
            select  
                ref_8.xxxxxxxx as c0, 
                ref_9.student_id2 as c1, 
                ref_8.student_id4 as c2, 
                (select student_id from students)
                   as c3
              from 
                students as ref_9
              where ((ref_8.ttt ||
-- 1617876982
 ref_8.ttt) 
                  or ((1<>1))) 
                and (((ref_9.student_id2 %
-- 149798315
 ref_8.ttt) 
                    or (ref_8.student_id4 is NULL)) 
                  and (ref_9.student_id3 %
-- 412776091
 ref_9.student_id3)))) as subq_1
      on (ref_1.xxxxxxxx >
-- 1520223205
 ref_2.ttt)
    on (ref_0.xxxxxxxx = ref_1.xxxxxxxx )
where (ref_3.student_id is not NULL) 
  or (VALUES
-- 1778818446
(
      ref_2.ttt) LIKE
-- 1081174232
 ADDDATE
-- 460686763
(
      ref_1.ttt,
      ref_2.ttt))