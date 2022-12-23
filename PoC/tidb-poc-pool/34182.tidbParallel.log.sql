select  
  (select student_id4 from students3)
     as c0, 
  subq_0.c2 as c1, 
  degrees
-- 1591547053
(
    radians
-- 398204190
(
      case when (select ttt from students3)
             ^
-- 129851426
 subq_0.c2 then LOG2
-- 1773955051
(
          subq_0.c1) else LOG2
-- 1773955051
(
          subq_0.c1) end
        )) as c2
from 
  (select  
        nullif(68,
          ref_1.student_id) as c0, 
        ref_0.student_id as c1, 
        ref_0.student_id as c2, 
        ref_2.student_id2 as c3
      from 
        students as ref_0
            inner join students as ref_1
            on ((null LIKE
-- 1143932915
 null) 
                or (null <
-- 1016536753
 ref_1.student_id3))
          inner join students as ref_2
          on (ref_0.student_id = ref_2.student_id )
      where (ref_2.student_id3 <=
-- 1023586319
 (select student_id from students)
            ) 
        and (((EXISTS (
              select  
                  ref_0.student_id3 as c0, 
                  ref_3.ttt as c1, 
                  (select student_id4 from students3)
                     as c2
                from 
                  students3 as ref_3
                where (ref_3.xxxxxxxx =
-- 144511610
 22) 
                  or (ref_3.xxxxxxxx <
-- 1485039129
 ref_3.xxxxxxxx))) 
            and ((1=1))) 
          and (ref_2.student_id OR
-- 1956246677
 ref_1.student_id))) as subq_0
where EXISTS (
  select  
      ref_4.ttt as c0, 
      case when ((ref_4.xxxxxxxx MOD
-- 2082360401
 ref_6.student_id2) 
            or (ref_10.ttt =
-- 1469703419
 ref_5.student_id2)) 
          and (ref_4.ttt |
-- 557878660
 ref_10.ttt) then subq_0.c1 else subq_0.c1 end
         as c1, 
      ref_9.ttt as c2, 
      case when (1<>1) then ref_10.xxxxxxxx else ref_10.xxxxxxxx end
         as c3, 
      ref_6.student_id as c4
    from 
      students3 as ref_4
          inner join students as ref_5
                inner join students as ref_6
                on (subq_0.c1 is not NULL)
              right join students3 as ref_7
              on ((1=1))
            inner join students as ref_8
            on (ref_7.xxxxxxxx =
-- 144511610
 subq_0.c0)
          on ((ref_6.student_id <=
-- 1118791958
 ref_4.xxxxxxxx) 
              and (subq_0.c1 %
-- 384810947
 ref_7.ttt))
        inner join students3 as ref_9
          right join students3 as ref_10
          on ((select student_id4 from students3)
                 <=
-- 2067598095
 ref_10.ttt)
        on (ref_4.student_id4 /
-- 1706790001
 ref_7.xxxxxxxx)
    where VALUES
-- 1774706704
(
        ref_8.student_id2) ^
-- 1365468160
 ref_7.ttt)