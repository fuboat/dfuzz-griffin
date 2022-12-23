select  
  case when ((select ttt from students3)
           >
-- 670864636
 (select ttt from students3)
          ) 
      or ((1<>1)) then 18 else 18 end
     as c0, 
  (select student_id from students)
     as c1
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c0 as c1, 
        ref_2.student_id as c2
      from 
        (select  
                ref_0.student_id as c0, 
                ref_0.student_id as c1
              from 
                students as ref_0
              where null MOD
-- 364182455
 (select xxxxxxxx from students3)
                  ) as subq_0
          right join students as ref_1
            inner join students as ref_2
            on ((ref_1.student_id3 is not NULL) 
                and ((select ttt from students3)
                     <
-- 1617090749
 null))
          on (subq_0.c0 = ref_2.student_id )
      where EXISTS (
        select  
            ref_3.student_id3 as c0, 
            ref_3.student_id2 as c1, 
            subq_0.c0 as c2, 
            ref_1.student_id3 as c3, 
            ref_2.student_id as c4, 
            ref_2.student_id2 as c5
          from 
            students as ref_3
          where ref_2.student_id3 XOR
-- 1347688676
 (select xxxxxxxx from students3)
              )) as subq_1
where ((((select xxxxxxxx from students3)
           >=
-- 532391594
 case when (select ttt from students3)
               /
-- 1127294351
 (select xxxxxxxx from students3)
               then coalesce((select ttt from students3)
              ,
            (select ttt from students3)
              ) else coalesce((select ttt from students3)
              ,
            (select ttt from students3)
              ) end
          ) 
      or (subq_1.c2 =
-- 1260065456
 LCASE
-- 1427475186
(
          (select ttt from students3)
            ))) 
    and (case when case when (select xxxxxxxx from students3)
                 |
-- 1171061130
 (select xxxxxxxx from students3)
                 then subq_1.c2 else subq_1.c2 end
             =
-- 688816393
 (select ttt from students3)
             then MOD
-- 409245441
(
          subq_1.c1,
          (select student_id4 from students3)
            ) else MOD
-- 409245441
(
          subq_1.c1,
          (select student_id4 from students3)
            ) end
         /
-- 1099293114
 VALUES
-- 740750414
(
        subq_1.c0))) 
  and ((subq_1.c1 ^
-- 470402871
 IS_UUID
-- 817336313
(
        null)) 
    and (coalesce(nullif(coalesce((select xxxxxxxx from students3)
              ,
            null),
          (select xxxxxxxx from students3)
            ),
        TIME_FORMAT
-- 659057843
(
          null,
          subq_1.c0)) &&
-- 892774519
 subq_1.c0))