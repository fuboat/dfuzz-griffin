select  
  ref_2.student_id2 as c0, 
  subq_0.c1 as c1
from 
  (select  
          ref_1.student_id3 as c0, 
          ref_0.student_id2 as c1
        from 
          students as ref_0
            inner join students as ref_1
            on ((select ttt from students3)
                   !=
-- 493902918
 (select xxxxxxxx from students3)
                  )
        where REPEAT
-- 1317276637
(
            ref_1.student_id,
            (select xxxxxxxx from students3)
              ) MOD
-- 965838862
 (select ttt from students3)
            ) as subq_0
    left join students as ref_2
    on (log
-- 463998697
(
          ref_2.student_id2,
          null) ^
-- 76638047
 subq_0.c0)
where (case when (ref_2.student_id3 <=
-- 143772480
 (select xxxxxxxx from students3)
            ) 
        or (ref_2.student_id !=
-- 1062740061
 (select xxxxxxxx from students3)
            ) then null else null end
       ||
-- 877671100
 case when (1<>1) then CRC32
-- 810999497
(
        (select ttt from students3)
          ) else CRC32
-- 810999497
(
        (select ttt from students3)
          ) end
      ) 
  or (ref_2.student_id3 |
-- 58974267
 case when EXISTS (
        select  
            ref_4.xxxxxxxx as c0
          from 
            students as ref_3
              right join students3 as ref_4
              on (ref_3.student_id = ref_4.student_id4 )
          where ref_4.xxxxxxxx OR
-- 919051904
 ref_4.xxxxxxxx) then SECOND
-- 2134802126
(
        case when (1<>1) then VALUES
-- 270208318
(
            ref_2.student_id) else VALUES
-- 270208318
(
            ref_2.student_id) end
          ) else SECOND
-- 2134802126
(
        case when (1<>1) then VALUES
-- 270208318
(
            ref_2.student_id) else VALUES
-- 270208318
(
            ref_2.student_id) end
          ) end
      )