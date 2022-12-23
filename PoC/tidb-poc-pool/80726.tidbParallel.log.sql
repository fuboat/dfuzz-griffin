select  
  subq_0.c0 as c0, 
  49 as c1, 
  subq_0.c0 as c2, 
  subq_1.c0 as c3, 
  subq_1.c1 as c4, 
  ref_4.student_id2 as c5
from 
  (select  
            ref_1.student_id2 as c0
          from 
            students as ref_0
              left join students as ref_1
              on ((((1<>1)) 
                    or ((EXISTS (
                        select  
                            ref_0.student_id as c0, 
                            ref_2.student_id3 as c1, 
                            ref_1.student_id as c2, 
                            ref_1.student_id3 as c3, 
                            ref_2.student_id2 as c4, 
                            ref_2.student_id3 as c5, 
                            34 as c6
                          from 
                            students as ref_2
                          where null <
-- 1759198234
 null)) 
                      or (((1<>1)) 
                        and (null AND
-- 602188113
 ref_1.student_id3)))) 
                  or ((1<>1)))
          where (select ttt from students3)
               <=
-- 1351554236
 (select ttt from students3)
              ) as subq_0
      right join (select  
            ref_3.student_id2 as c0, 
            ref_3.student_id3 as c1
          from 
            students as ref_3
          where null <
-- 1593005632
 ref_3.student_id3) as subq_1
      on (((subq_0.c0 >=
-- 1145580777
 (select ttt from students3)
                ) 
            or (null MOD
-- 196733495
 (select xxxxxxxx from students3)
                )) 
          or (subq_0.c0 <=
-- 190397991
 null))
    right join students as ref_4
    on (subq_1.c0 = ref_4.student_id )
where (case when LEAST
-- 568851210
(
          subq_1.c1,
          (select xxxxxxxx from students3)
            ) ^
-- 2045156839
 (select ttt from students3)
           then (select ttt from students3)
         else (select ttt from students3)
         end
       ||
-- 413854447
 case when VALUES
-- 1214098358
(
          ref_4.student_id) ||
-- 488649731
 ref_4.student_id2 then case when null %
-- 1052751783
 ref_4.student_id then null else null end
         else case when null %
-- 1052751783
 ref_4.student_id then null else null end
         end
      ) 
  and (ref_4.student_id ^
-- 281727883
 case when REPEAT
-- 1213773881
(
          (select ttt from students3)
            ,
          subq_1.c1) *
-- 1643283209
 (select ttt from students3)
           then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      )