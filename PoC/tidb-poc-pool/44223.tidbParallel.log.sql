select  
  ref_0.student_id3 as c0, 
  nullif(subq_0.c2,
    repeat
-- 1698187598
(
      null,
      null)) as c1, 
  ref_0.student_id as c2, 
  subq_0.c3 as c3, 
  subq_1.c1 as c4, 
  subq_0.c0 as c5, 
  case when (subq_0.c4 ^
-- 1960840507
 ref_0.student_id) 
      and (subq_1.c0 XOR
-- 419186726
 (select student_id from students)
          ) then subq_0.c4 else subq_0.c4 end
     as c6, 
  ref_0.student_id as c7
from 
  students as ref_0
    right join (select  
            ref_1.student_id as c0, 
            ref_1.student_id2 as c1, 
            ref_1.student_id as c2, 
            (select student_id from students)
               as c3, 
            ref_1.student_id2 as c4
          from 
            students as ref_1
          where (select ttt from students3)
               &
-- 1278893608
 null) as subq_0
      right join (select  
            ref_2.ttt as c0, 
            ref_2.ttt as c1, 
            10 as c2
          from 
            students3 as ref_2
          where (((1<>1)) 
              or ((1=1))) 
            and (ref_2.xxxxxxxx =
-- 260583252
 ref_2.xxxxxxxx)) as subq_1
      on (subq_0.c4 ^
-- 1960840507
 subq_0.c4)
    on (ref_0.student_id3 = subq_0.c0 )
where case when subq_0.c0 &
-- 1794296349
 INET_ATON
-- 1062338979
(
        ref_0.student_id) then nullif((select xxxxxxxx from students3)
        ,
      (select xxxxxxxx from students3)
        ) else nullif((select xxxxxxxx from students3)
        ,
      (select xxxxxxxx from students3)
        ) end
     XOR
-- 1771503883
 case when subq_1.c1 ^
-- 1892349609
 case when subq_1.c0 &&
-- 527901404
 (select xxxxxxxx from students3)
             then case when (subq_0.c4 is not NULL) 
            or ((1=1)) then VALUES
-- 481556032
(
            subq_0.c4) else VALUES
-- 481556032
(
            subq_0.c4) end
           else case when (subq_0.c4 is not NULL) 
            or ((1=1)) then VALUES
-- 481556032
(
            subq_0.c4) else VALUES
-- 481556032
(
            subq_0.c4) end
           end
         then MICROSECOND
-- 2086854189
(
      subq_0.c0) else MICROSECOND
-- 2086854189
(
      subq_0.c0) end
    