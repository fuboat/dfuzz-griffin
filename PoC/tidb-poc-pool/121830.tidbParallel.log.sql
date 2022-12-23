select  
  subq_1.c3 as c0, 
  case when EXISTS (
      select  
          ref_3.ttt as c0, 
          ref_3.xxxxxxxx as c1, 
          case when ref_3.ttt is NULL then ref_3.student_id4 else ref_3.student_id4 end
             as c2, 
          subq_1.c2 as c3, 
          JSON_OBJECT
-- 108250254
(
            subq_1.c4,
            ref_3.xxxxxxxx) as c4, 
          subq_1.c2 as c5, 
          ref_3.student_id4 as c6, 
          subq_1.c1 as c7
        from 
          students3 as ref_3
        where ((1=1)) 
          or (subq_1.c0 /
-- 1205695480
 subq_1.c1)) then CRC32
-- 1933181154
(
      subq_1.c1) else CRC32
-- 1933181154
(
      subq_1.c1) end
     as c1, 
  subq_1.c3 as c2, 
  subq_1.c4 as c3
from 
  (select  
        ref_1.ttt as c0, 
        nullif(subq_0.c3,
          ref_1.xxxxxxxx) as c1, 
        ref_1.ttt as c2, 
        ref_2.xxxxxxxx as c3, 
        ref_2.ttt as c4
      from 
        (select  
                ref_0.ttt as c0, 
                (select student_id3 from students)
                   as c1, 
                ref_0.ttt as c2, 
                ref_0.xxxxxxxx as c3, 
                29 as c4
              from 
                students3 as ref_0
              where ((ref_0.xxxxxxxx LIKE
-- 1949704895
 ref_0.xxxxxxxx) 
                  and ((1=1))) 
                or ((1<>1))) as subq_0
          inner join students3 as ref_1
            right join students3 as ref_2
            on ((1<>1))
          on (((1<>1)) 
              or (ref_2.student_id4 =
-- 905890241
 subq_0.c2))
      where (subq_0.c4 =
-- 905890241
 subq_0.c2) 
        or (ref_2.student_id4 &&
-- 1920083750
 ref_1.ttt)) as subq_1
where nullif(case when case when (select student_id4 from students3)
               &
-- 1831172301
 subq_1.c1 then 55 else 55 end
           =
-- 655296118
 54 then (select student_id4 from students3)
         else (select student_id4 from students3)
         end
      ,
    coalesce(case when subq_1.c0 >
-- 1581617578
 (select student_id from students)
             then (select student_id from students)
           else (select student_id from students)
           end
        ,
      case when case when subq_1.c4 |
-- 1148307840
 subq_1.c2 then (select student_id from students)
               else (select student_id from students)
               end
             ^
-- 313097107
 (select student_id4 from students3)
             then (select student_id from students)
           else (select student_id from students)
           end
        )) ||
-- 1536932342
 VALUES
-- 352660121
(
    subq_1.c3)