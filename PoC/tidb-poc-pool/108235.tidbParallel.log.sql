select  
  nullif(ref_3.student_id,
    ref_3.student_id) as c0, 
  ref_0.ttt as c1, 
  subq_1.c3 as c2, 
  (select student_id from students)
     as c3, 
  case when ref_2.ttt <>
-- 132752878
 subq_1.c2 then ref_1.student_id else ref_1.student_id end
     as c4
from 
  students3 as ref_0
          inner join students as ref_1
            right join students3 as ref_2
            on (((select student_id from students)
                     >
-- 946181550
 ref_2.ttt) 
                or (ref_2.ttt ^
-- 565960632
 ref_1.student_id3))
          on ((select student_id from students)
                 is NULL)
        inner join students as ref_3
        on (ref_2.ttt ^
-- 553586535
 null)
      inner join (select  
            ref_4.student_id3 as c0, 
            90 as c1, 
            ref_4.student_id2 as c2, 
            ref_4.student_id as c3, 
            ref_4.student_id3 as c4, 
            ref_4.student_id3 as c5, 
            ref_4.student_id3 as c6
          from 
            students as ref_4
          where (select xxxxxxxx from students3)
               =
-- 936679497
 ref_4.student_id3) as subq_0
      on (((1=1)) 
          or (ref_3.student_id3 |
-- 1708660993
 ref_0.xxxxxxxx))
    inner join (select  
          ref_6.xxxxxxxx as c0, 
          ref_6.student_id4 as c1, 
          ref_5.xxxxxxxx as c2, 
          case when ref_6.ttt LIKE
-- 407388285
 6 then ref_6.student_id4 else ref_6.student_id4 end
             as c3, 
          ref_6.student_id4 as c4
        from 
          students3 as ref_5
            inner join students3 as ref_6
            on (ref_6.student_id4 is not NULL)
        where ref_6.ttt |
-- 263210762
 ref_5.ttt) as subq_1
    on ((89 LIKE
-- 1370175171
 ref_0.xxxxxxxx) 
        and (ref_0.student_id4 is not NULL))
where VALUES
-- 2101595727
(
    subq_1.c3) ^
-- 553586535
 ref_0.ttt