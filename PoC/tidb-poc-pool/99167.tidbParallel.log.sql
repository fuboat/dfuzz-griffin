select  
  subq_0.c1 as c0, 
  (select student_id from students)
     as c1, 
  log
-- 1377580303
(
    subq_0.c4) as c2, 
  79 as c3
from 
  (select  
        ref_6.student_id2 as c0, 
        ref_1.student_id2 as c1, 
        ref_6.student_id as c2, 
        ref_4.student_id as c3, 
        ref_0.student_id3 as c4
      from 
        students as ref_0
              inner join students as ref_1
              on (((EXISTS (
                      select  
                          ref_0.student_id as c0, 
                          ref_2.student_id2 as c1, 
                          ref_0.student_id3 as c2, 
                          ref_2.student_id3 as c3, 
                          ref_1.student_id2 as c4, 
                          ref_1.student_id2 as c5, 
                          (select student_id4 from students3)
                             as c6
                        from 
                          students as ref_2
                        where (select ttt from students3)
                             <>
-- 784642806
 null)) 
                    and ((((select xxxxxxxx from students3)
                             MOD
-- 2078982033
 null) 
                        or (ref_1.student_id3 is NULL)) 
                      and ((select student_id from students)
                           |
-- 2069834201
 null))) 
                  or (ref_0.student_id3 &&
-- 1113092953
 (select ttt from students3)
                      ))
            right join students3 as ref_3
                left join students as ref_4
                  left join students3 as ref_5
                  on (ref_5.xxxxxxxx *
-- 1002395888
 ref_5.student_id4)
                on (ref_4.student_id is not NULL)
              right join students as ref_6
              on (ref_4.student_id2 &&
-- 2080625176
 36)
            on (ref_3.ttt &
-- 1634122034
 ref_5.xxxxxxxx)
          left join students as ref_7
          on (ref_0.student_id is not NULL)
      where ((ref_3.ttt ^
-- 1477207840
 ref_3.xxxxxxxx) 
          and ((1<>1))) 
        or ((ref_3.ttt <
-- 939452937
 ref_3.ttt) 
          or (ref_5.ttt =
-- 601902703
 ref_3.ttt))) as subq_0
where LEFT
-- 536759994
(
    null,
    subq_0.c3) &
-- 1153959982
 case when coalesce(case when ((null /
-- 1100017385
 null) 
              or ((select ttt from students3)
                   &&
-- 1834753815
 subq_0.c2)) 
            and ((select ttt from students3)
                 <=
-- 641900527
 (select ttt from students3)
                ) then null else null end
          ,
        VALUES
-- 29277561
(
          subq_0.c0)) !=
-- 94141667
 (select xxxxxxxx from students3)
         then (select ttt from students3)
       else (select ttt from students3)
       end
    