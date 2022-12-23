select  
  43 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3
from 
  (select  
        ref_5.xxxxxxxx as c0
      from 
        students as ref_0
                inner join students3 as ref_1
                on (ref_1.student_id4 *
-- 1913849180
 ref_1.xxxxxxxx)
              inner join students as ref_2
              on (ref_0.student_id3 =
-- 49922390
 ref_1.ttt)
            left join students3 as ref_3
                right join students as ref_4
                on (ref_4.student_id2 >=
-- 769003968
 ref_3.ttt)
              inner join students3 as ref_5
                inner join students as ref_6
                on ((((ref_5.student_id4 >=
-- 512731902
 ref_6.student_id2) 
                        and ((ref_5.xxxxxxxx >=
-- 1228986977
 ref_5.ttt) 
                          and ((ref_5.student_id4 OR
-- 1481562295
 (select xxxxxxxx from students3)
                                ) 
                            and ((1<>1))))) 
                      and (ref_6.student_id3 is NULL)) 
                    and (ref_5.student_id4 <=
-- 2116934551
 27))
              on ((select ttt from students3)
                     &&
-- 1549708776
 ref_3.xxxxxxxx)
            on ((ref_6.student_id3 &&
-- 1178641342
 ref_3.ttt) 
                or (ref_2.student_id3 is not NULL))
          inner join students3 as ref_7
              inner join students as ref_8
              on ((1<>1))
            right join students as ref_9
            on ((ref_7.xxxxxxxx &
-- 788193961
 ref_7.ttt) 
                or ((1=1)))
          on (ref_9.student_id2 is NULL)
      where ref_5.xxxxxxxx is not NULL) as subq_0
where (case when ((select student_id from students)
             MOD
-- 1313402940
 (select ttt from students3)
            ) 
        or (subq_0.c0 XOR
-- 470460649
 subq_0.c0) then VALUES
-- 907865037
(
        subq_0.c0) else VALUES
-- 907865037
(
        subq_0.c0) end
       >=
-- 769003968
 (select ttt from students3)
      ) 
  or (subq_0.c0 MOD
-- 1353093462
 subq_0.c0)