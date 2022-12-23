select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1, 
  case when case when subq_0.c1 =
-- 670269905
 null then case when (1=1) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when (1=1) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
         LIKE
-- 561115944
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
     as c2
from 
  (select  
        87 as c0, 
        ref_0.student_id as c1
      from 
        students as ref_0
                  right join students3 as ref_1
                  on ((1<>1))
                left join students as ref_2
                on (ref_2.student_id &&
-- 1445567796
 ref_1.xxxxxxxx)
              inner join students3 as ref_3
                right join students3 as ref_4
                on (((ref_4.student_id4 OR
-- 214403805
 ref_3.xxxxxxxx) 
                      and (ref_3.ttt is NULL)) 
                    or (ref_3.xxxxxxxx ||
-- 2041191228
 (select student_id4 from students3)
                        ))
              on (ref_1.ttt &
-- 2065051334
 ref_2.student_id)
            left join students3 as ref_5
                inner join students3 as ref_6
                  inner join students as ref_7
                  on (ref_6.student_id4 = ref_7.student_id )
                on (ref_7.student_id =
-- 1068812584
 ref_5.ttt)
              right join students as ref_8
                left join students3 as ref_9
                on (ref_9.xxxxxxxx AND
-- 1493584485
 ref_8.student_id3)
              on ((EXISTS (
                    select  
                        ref_9.student_id4 as c0
                      from 
                        students3 as ref_10
                      where 40 is not NULL)) 
                  or ((ref_8.student_id2 |
-- 1065212892
 null) 
                    or (ref_5.ttt <
-- 1790325783
 ref_7.student_id)))
            on ((((1=1)) 
                  and ((1=1))) 
                and (((1<>1)) 
                  or ((ref_9.xxxxxxxx |
-- 19451109
 ref_6.student_id4) 
                    or (ref_4.xxxxxxxx XOR
-- 1351715685
 ref_6.ttt))))
          inner join students3 as ref_11
              left join students as ref_12
                inner join students3 as ref_13
                on (ref_13.xxxxxxxx <=
-- 1062903959
 ref_13.xxxxxxxx)
              on (ref_11.xxxxxxxx %
-- 540672475
 ref_13.student_id4)
            right join students as ref_14
              right join students as ref_15
              on ((1=1))
            on ((ref_13.xxxxxxxx %
-- 2073829296
 ref_11.xxxxxxxx) 
                or (((1<>1)) 
                  and ((1<>1))))
          on (ref_4.xxxxxxxx <>
-- 399031711
 ref_2.student_id)
      where ((((1<>1)) 
            or ((ref_11.ttt <>
-- 2123472891
 ref_11.ttt) 
              and ((ref_4.ttt |
-- 2041555027
 ref_11.ttt) 
                or (ref_5.ttt <
-- 1973870590
 ref_4.ttt)))) 
          and ((ref_13.xxxxxxxx /
-- 1824995261
 ref_11.xxxxxxxx) 
            and (ref_13.xxxxxxxx &&
-- 1391848875
 ref_9.ttt))) 
        and (ref_1.xxxxxxxx OR
-- 1755649752
 ref_4.xxxxxxxx)) as subq_0
where case when nullif((select xxxxxxxx from students3)
          ,
        nullif(VALUES
-- 83928738
(
            subq_0.c0),
          (select xxxxxxxx from students3)
            )) *
-- 993799694
 null then LOCATE
-- 506741685
(
      subq_0.c1,
      (select xxxxxxxx from students3)
        ) else LOCATE
-- 506741685
(
      subq_0.c1,
      (select xxxxxxxx from students3)
        ) end
     ||
-- 956188387
 subq_0.c1