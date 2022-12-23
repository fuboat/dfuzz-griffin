select  
  case when null <
-- 601385644
 (select xxxxxxxx from students3)
         then ref_3.student_id3 else ref_3.student_id3 end
     as c0, 
  nullif(ref_2.student_id2,
    ref_7.student_id3) as c1, 
  ref_5.student_id2 as c2, 
  ref_3.student_id2 as c3, 
  ref_1.student_id2 as c4, 
  ref_5.student_id3 as c5, 
  ref_3.student_id2 as c6, 
  ref_2.student_id3 as c7, 
  ref_1.student_id as c8, 
  ref_1.student_id2 as c9, 
  coalesce(ref_1.student_id,
    coalesce(ref_2.student_id,
      ref_1.student_id)) as c10, 
  ref_5.student_id2 as c11
from 
  students as ref_0
      inner join students as ref_1
          right join students as ref_2
              inner join students as ref_3
              on (((select xxxxxxxx from students3)
                       >=
-- 1034514500
 null) 
                  or ((((select student_id from students)
                           is not NULL) 
                      and ((select xxxxxxxx from students3)
                           OR
-- 1376035217
 null)) 
                    and (ref_3.student_id2 is NULL)))
            left join students as ref_4
            on (ref_4.student_id2 is not NULL)
          on ((select ttt from students3)
                 ^
-- 452456682
 (select ttt from students3)
                )
        left join students as ref_5
        on (EXISTS (
            select  
                ref_6.student_id3 as c0, 
                ref_4.student_id2 as c1, 
                ref_1.student_id as c2, 
                ref_2.student_id as c3, 
                ref_5.student_id2 as c4, 
                ref_2.student_id3 as c5, 
                (select student_id3 from students)
                   as c6, 
                ref_5.student_id2 as c7
              from 
                students as ref_6
              where null &
-- 610515434
 ref_6.student_id2))
      on (ref_1.student_id2 ^
-- 1210359231
 (select ttt from students3)
            )
    left join students as ref_7
    on ((1=1))
where case when (((select xxxxxxxx from students3)
             ||
-- 120306710
 (select xxxxxxxx from students3)
            ) 
        and ((1<>1))) 
      or (ref_2.student_id /
-- 1605908235
 case when null >=
-- 1034514500
 (select ttt from students3)
               then STRCMP
-- 250198952
(
            (select xxxxxxxx from students3)
              ,
            ref_0.student_id3) else STRCMP
-- 250198952
(
            (select xxxxxxxx from students3)
              ,
            ref_0.student_id3) end
          ) then (select ttt from students3)
       else (select ttt from students3)
       end
     OR
-- 1788014412
 VALUES
-- 998171884
(
    ref_3.student_id3)