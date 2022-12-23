select  
  subq_0.c0 as c0
from 
  (select  
        ref_4.student_id as c0
      from 
        students3 as ref_0
              left join students as ref_1
              on ((ref_0.ttt OR
-- 1281830857
 ref_0.ttt) 
                  and (((ref_0.xxxxxxxx !=
-- 2145174067
 ref_1.student_id3) 
                      and ((1=1))) 
                    or (ref_0.ttt &&
-- 1194953865
 ref_0.xxxxxxxx)))
            right join students3 as ref_2
              inner join students as ref_3
              on (ref_2.ttt /
-- 1476153275
 13)
            on (ref_3.student_id3 is NULL)
          right join students as ref_4
          on ((ref_2.xxxxxxxx AND
-- 1387036159
 null) 
              or (ref_0.student_id4 =
-- 780821396
 ref_0.xxxxxxxx))
      where ref_2.xxxxxxxx !=
-- 336465782
 ref_2.ttt) as subq_0
where ((AES_DECRYPT
-- 670752506
(
        63,
        subq_0.c0) OR
-- 1025125849
 subq_0.c0) 
    and (case when subq_0.c0 &
-- 752392754
 (select student_id from students)
             then null else null end
         /
-- 771151432
 case when null /
-- 1351797369
 (select xxxxxxxx from students3)
             then (select ttt from students3)
           else (select ttt from students3)
           end
        )) 
  or ((JSON_OBJECT
-- 1186896499
(
        VALUES
-- 395738724
(
          subq_0.c0),
        case when subq_0.c0 AND
-- 1144278050
 subq_0.c0 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ) AND
-- 1344247686
 null) 
    or (subq_0.c0 LIKE
-- 1407392292
 case when (select xxxxxxxx from students3)
             <=
-- 404158660
 ATAN2
-- 2135019593
(
            subq_0.c0,
            null) then null else null end
        ))