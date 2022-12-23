select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  ref_1.student_id2 as c2, 
  ref_1.student_id2 as c3, 
  ref_7.student_id2 as c4, 
  ref_1.student_id2 as c5, 
  ref_10.xxxxxxxx as c6, 
  ref_11.student_id4 as c7, 
  ref_8.student_id as c8, 
  SUBTIME
-- 1893820606
(
    ref_11.student_id4,
    (select xxxxxxxx from students3)
      ) as c9, 
  ref_11.ttt as c10, 
  ref_1.student_id3 as c11, 
  ref_7.student_id as c12, 
  ref_0.student_id4 as c13, 
  case when (EXISTS (
        select  
            ref_12.student_id as c0
          from 
            students as ref_12
          where (ref_2.xxxxxxxx *
-- 556202568
 ref_11.xxxxxxxx) 
            and ((ref_2.xxxxxxxx *
-- 556202568
 ref_2.xxxxxxxx) 
              or (((45 <
-- 1308330959
 ref_1.student_id2) 
                  or (((1<>1)) 
                    and (ref_7.student_id is not NULL))) 
                and (ref_9.student_id2 is not NULL))))) 
      or (ref_11.ttt XOR
-- 791018654
 ref_2.ttt) then upper
-- 1770016228
(
      (select student_id4 from students3)
        ) else upper
-- 1770016228
(
      (select student_id4 from students3)
        ) end
     as c14
from 
  students3 as ref_0
        inner join students as ref_1
            inner join students3 as ref_2
            on (ref_2.student_id4 is not NULL)
          inner join (select  
                ref_4.student_id as c0, 
                ref_3.student_id2 as c1, 
                ref_3.student_id as c2, 
                ref_4.student_id as c3
              from 
                students as ref_3
                  inner join students as ref_4
                  on (EXISTS (
                      select  
                          ref_3.student_id as c0, 
                          (select student_id from students)
                             as c1
                        from 
                          students as ref_5
                        where null &&
-- 562824495
 (select xxxxxxxx from students3)
                            ))
              where EXISTS (
                select  
                    84 as c0, 
                    ref_3.student_id as c1, 
                    (select ttt from students3)
                       as c2, 
                    ref_3.student_id2 as c3, 
                    ref_4.student_id as c4, 
                    40 as c5, 
                    (select ttt from students3)
                       as c6
                  from 
                    students3 as ref_6
                  where ref_6.xxxxxxxx &&
-- 562824495
 null)) as subq_0
          on (subq_0.c1 <>
-- 376544687
 ref_2.xxxxxxxx)
        on (ref_2.student_id4 <
-- 1230886687
 ref_0.xxxxxxxx)
      left join students as ref_7
      on (ref_1.student_id = ref_7.student_id )
    inner join students as ref_8
      inner join students as ref_9
          inner join students3 as ref_10
          on (ref_10.xxxxxxxx |
-- 227068632
 ref_10.xxxxxxxx)
        right join students3 as ref_11
        on (ref_10.ttt &&
-- 400889327
 null)
      on ((1=1))
    on (ref_8.student_id ||
-- 1247655423
 ref_9.student_id2)
where (ref_11.ttt OR
-- 697661741
 VALUES
-- 1232549909
(
      ref_10.ttt)) 
  and ((case when ref_1.student_id2 &
-- 673424768
 ref_2.ttt then ref_7.student_id2 else ref_7.student_id2 end
         XOR
-- 1117667944
 ref_10.xxxxxxxx) 
    and (ref_1.student_id3 ^
-- 1426647847
 subq_0.c1))