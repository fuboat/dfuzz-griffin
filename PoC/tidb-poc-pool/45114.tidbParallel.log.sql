select  
  (select student_id from students)
     as c0, 
  subq_0.c1 as c1
from 
  (select  
        VALUES
-- 1355128121
(
          ref_5.student_id2) as c0, 
        ref_7.student_id4 as c1, 
        ref_5.student_id2 as c2, 
        case when (1<>1) then ref_7.ttt else ref_7.ttt end
           as c3, 
        case when ref_4.student_id OR
-- 1287087586
 ref_5.student_id3 then ref_7.ttt else ref_7.ttt end
           as c4
      from 
        students3 as ref_0
                  right join students3 as ref_1
                  on (ref_1.student_id4 <
-- 501797827
 ref_0.xxxxxxxx)
                right join students3 as ref_2
                on ((ref_1.xxxxxxxx is NULL) 
                    or (EXISTS (
                      select  
                          ref_0.ttt as c0, 
                          ref_1.ttt as c1, 
                          ref_2.xxxxxxxx as c2, 
                          ref_2.ttt as c3, 
                          ref_2.ttt as c4, 
                          ref_1.student_id4 as c5, 
                          ref_0.xxxxxxxx as c6
                        from 
                          students3 as ref_3
                        where (1=1))))
              inner join students as ref_4
              on ((1=1))
            left join students as ref_5
              inner join students as ref_6
              on ((1=1))
            on ((select student_id from students)
                   %
-- 1133126168
 ref_1.xxxxxxxx)
          inner join students3 as ref_7
            inner join students3 as ref_8
            on (ref_8.ttt MOD
-- 2111866225
 ref_8.ttt)
          on ((ref_1.ttt is not NULL) 
              or (ref_4.student_id3 AND
-- 1316819339
 ref_1.xxxxxxxx))
      where ref_0.ttt >
-- 82423444
 ref_8.xxxxxxxx) as subq_0
where (subq_0.c4 LIKE
-- 1777080124
 case when ((select xxxxxxxx from students3)
             %
-- 645202512
 coalesce(null,
            null)) 
        and (subq_0.c3 >=
-- 268323726
 subq_0.c1) then case when EXISTS (
          select  
              ref_9.ttt as c0, 
              subq_0.c2 as c1, 
              ref_9.student_id4 as c2, 
              subq_0.c3 as c3, 
              ref_9.student_id4 as c4, 
              ref_9.ttt as c5, 
              subq_0.c1 as c6, 
              ref_9.xxxxxxxx as c7, 
              subq_0.c4 as c8, 
              subq_0.c3 as c9
            from 
              students3 as ref_9
            where (select xxxxxxxx from students3)
                 <=
-- 580149776
 subq_0.c3) then null else null end
         else case when EXISTS (
          select  
              ref_9.ttt as c0, 
              subq_0.c2 as c1, 
              ref_9.student_id4 as c2, 
              subq_0.c3 as c3, 
              ref_9.student_id4 as c4, 
              ref_9.ttt as c5, 
              subq_0.c1 as c6, 
              ref_9.xxxxxxxx as c7, 
              subq_0.c4 as c8, 
              subq_0.c3 as c9
            from 
              students3 as ref_9
            where (select xxxxxxxx from students3)
                 <=
-- 580149776
 subq_0.c3) then null else null end
         end
      ) 
  and (subq_0.c0 >
-- 1597229291
 subq_0.c4)