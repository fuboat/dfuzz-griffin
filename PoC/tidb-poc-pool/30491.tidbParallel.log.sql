select  
  case when (subq_0.c4 ^
-- 864101839
 nullif(subq_0.c1,
          subq_0.c1)) 
      or (subq_0.c2 <=
-- 1346811305
 subq_0.c3) then COALESCE
-- 1561812722
(
      subq_0.c0,
      case when subq_0.c1 <
-- 1395235128
 (select student_id4 from students3)
             then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ) else COALESCE
-- 1561812722
(
      subq_0.c0,
      case when subq_0.c1 <
-- 1395235128
 (select student_id4 from students3)
             then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ) end
     as c0, 
  subq_0.c1 as c1, 
  (select student_id from students)
     as c2, 
  subq_0.c1 as c3, 
  subq_0.c4 as c4, 
  subq_0.c2 as c5, 
  subq_0.c4 as c6
from 
  (select  
        ref_4.student_id2 as c0, 
        (select ttt from students3)
           as c1, 
        ref_0.student_id3 as c2, 
        ref_1.student_id as c3, 
        59 as c4
      from 
        students as ref_0
            left join students as ref_1
            on (((((select xxxxxxxx from students3)
                         >
-- 246247255
 (select xxxxxxxx from students3)
                        ) 
                    or (ref_1.student_id is NULL)) 
                  or ((1=1))) 
                and (ref_1.student_id3 LIKE
-- 1113502215
 null))
          left join students as ref_2
            right join students as ref_3
              inner join students as ref_4
              on (ref_4.student_id ||
-- 927376882
 null)
            on (ref_2.student_id3 = ref_4.student_id )
          on (null <=
-- 654887343
 ref_2.student_id3)
      where AES_DECRYPT
-- 356684278
(
          null,
          VALUES
-- 962564682
(
            ref_1.student_id)) <
-- 1395235128
 ref_3.student_id) as subq_0
where ATAN2
-- 1031126087
(
    subq_0.c2,
    (select xxxxxxxx from students3)
      ) ||
-- 927376882
 nullif(null,
    (select xxxxxxxx from students3)
      )