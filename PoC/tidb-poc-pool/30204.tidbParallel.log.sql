select  
  nullif(subq_0.c4,
    AES_ENCRYPT
-- 141996378
(
      TIMESTAMP
-- 462640738
(
        subq_0.c4),
      case when (((1<>1)) 
            and ((select ttt from students3)
                 /
-- 1989480506
 subq_0.c0)) 
          and (subq_0.c3 <=
-- 1080788326
 (select student_id from students)
              ) then pow
-- 986921297
(
          (select ttt from students3)
            ,
          (select xxxxxxxx from students3)
            ) else pow
-- 986921297
(
          (select ttt from students3)
            ,
          (select xxxxxxxx from students3)
            ) end
        )) as c0, 
  case when subq_0.c5 OR
-- 677860580
 subq_0.c4 then subq_0.c6 else subq_0.c6 end
     as c1, 
  subq_0.c5 as c2, 
  (select student_id4 from students3)
     as c3, 
  subq_0.c1 as c4, 
  (select ttt from students3)
     as c5
from 
  (select  
        ref_2.student_id4 as c0, 
        (select student_id3 from students)
           as c1, 
        ref_0.student_id as c2, 
        nullif(ref_1.student_id4,
          ref_2.student_id4) as c3, 
        ref_2.xxxxxxxx as c4, 
        ref_1.student_id4 as c5, 
        ref_2.student_id4 as c6
      from 
        students as ref_0
            right join students3 as ref_1
            on ((ref_0.student_id3 &
-- 1866993342
 ref_0.student_id2) 
                or (81 is NULL))
          left join students3 as ref_2
          on (ref_1.xxxxxxxx <
-- 2109128336
 ref_1.ttt)
      where ((select ttt from students3)
             &
-- 1399184256
 ref_0.student_id3) 
        or ((1<>1))) as subq_0
where (select ttt from students3)
     |
-- 1363767613
 case when subq_0.c2 <
-- 276088183
 case when subq_0.c3 XOR
-- 214050371
 (select ttt from students3)
             then VALUES
-- 1173812467
(
          subq_0.c4) else VALUES
-- 1173812467
(
          subq_0.c4) end
         then subq_0.c4 else subq_0.c4 end
    