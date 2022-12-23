select  
  subq_0.c5 as c0, 
  subq_0.c5 as c1
from 
  (select  
        ref_0.student_id3 as c0, 
        1 as c1, 
        (select student_id3 from students)
           as c2, 
        ref_0.student_id as c3, 
        ref_1.student_id as c4, 
        ref_1.student_id3 as c5, 
        ref_1.student_id as c6, 
        ref_1.student_id3 as c7, 
        ref_1.student_id2 as c8, 
        ref_1.student_id2 as c9, 
        ref_1.student_id3 as c10
      from 
        students as ref_0
          left join students as ref_1
          on (ref_0.student_id = ref_1.student_id )
      where (1=1)) as subq_0
where AES_DECRYPT
-- 733450907
(
    LN
-- 247849492
(
      coalesce((select xxxxxxxx from students3)
          ,
        case when (1<>1) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          )),
    ADDTIME
-- 168057522
(
      nullif((select ttt from students3)
          ,
        VALUES
-- 1791559189
(
          subq_0.c6)),
      subq_0.c5)) %
-- 1059961393
 COERCIBILITY
-- 1230769829
(
    subq_0.c0)