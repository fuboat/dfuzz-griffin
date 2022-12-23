select  
  ref_2.student_id as c0, 
  subq_0.c0 as c1, 
  ref_3.student_id3 as c2, 
  subq_0.c0 as c3, 
  ref_3.student_id2 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8
from 
  (select  
              48 as c0
            from 
              students as ref_0
                left join students as ref_1
                on (null OR
-- 1426819080
 (select xxxxxxxx from students3)
                      )
            where (select ttt from students3)
                 MOD
-- 1450956042
 (select xxxxxxxx from students3)
                ) as subq_0
        right join students as ref_2
          left join students as ref_3
          on ((select ttt from students3)
                 AND
-- 624549797
 (select ttt from students3)
                )
        on ((select ttt from students3)
               >=
-- 213801961
 (select ttt from students3)
              )
      left join students as ref_4
      on (ref_2.student_id3 = ref_4.student_id )
    inner join students as ref_5
    on (ref_2.student_id = ref_5.student_id )
where case when (((select xxxxxxxx from students3)
             |
-- 1985433483
 (select ttt from students3)
            ) 
        or ((ref_5.student_id3 %
-- 137806862
 null) 
          or ((ref_5.student_id3 ||
-- 765326717
 (select xxxxxxxx from students3)
                ) 
            or (ref_5.student_id AND
-- 474613996
 null)))) 
      and ((1=1)) then CONCAT
-- 274325361
(
      nullif(null,
        case when ref_4.student_id2 is not NULL then VALUES
-- 63056055
(
            ref_3.student_id) else VALUES
-- 63056055
(
            ref_3.student_id) end
          )) else CONCAT
-- 274325361
(
      nullif(null,
        case when ref_4.student_id2 is not NULL then VALUES
-- 63056055
(
            ref_3.student_id) else VALUES
-- 63056055
(
            ref_3.student_id) end
          )) end
     !=
-- 1957747793
 ref_4.student_id