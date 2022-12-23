select  
  88 as c0, 
  coalesce(TIMEDIFF
-- 1203013321
(
      null,
      case when null <=
-- 434248626
 (select xxxxxxxx from students3)
             then null else null end
        ),
    (select xxxxxxxx from students3)
      ) as c1, 
  subq_0.c0 as c2, 
  ref_1.student_id2 as c3, 
  ref_1.student_id3 as c4, 
  YEAR
-- 716385387
(
    (select xxxxxxxx from students3)
      ) as c5, 
  subq_0.c0 as c6, 
  ref_1.student_id as c7
from 
  students as ref_0
      right join students as ref_1
      on (ref_0.student_id3 is NULL)
    left join (select distinct 
          ref_2.student_id2 as c0
        from 
          students as ref_2
            left join students as ref_3
            on (ref_2.student_id = ref_3.student_id )
        where null &
-- 939819582
 null) as subq_0
    on (ref_1.student_id = subq_0.c0 )
where case when 91 AND
-- 828388027
 ref_0.student_id2 then VALUES
-- 1424415507
(
      ref_0.student_id) else VALUES
-- 1424415507
(
      ref_0.student_id) end
     =
-- 337739299
 char_length
-- 1888520737
(
    null)