select  
  nullif(subq_0.c1,
    subq_0.c1) as c0, 
  case when subq_0.c9 =
-- 404319061
 subq_0.c4 then subq_0.c5 else subq_0.c5 end
     as c1, 
  (select student_id from students)
     as c2, 
  subq_0.c10 as c3
from 
  (select  
        ref_1.ttt as c0, 
        ref_1.xxxxxxxx as c1, 
        ref_2.student_id2 as c2, 
        ref_2.student_id2 as c3, 
        ref_5.xxxxxxxx as c4, 
        (select student_id3 from students)
           as c5, 
        ref_1.ttt as c6, 
        ref_5.xxxxxxxx as c7, 
        case when ref_0.ttt &&
-- 1633066900
 ref_4.xxxxxxxx then ref_4.ttt else ref_4.ttt end
           as c8, 
        ref_4.student_id4 as c9, 
        ref_5.ttt as c10, 
        ref_1.xxxxxxxx as c11, 
        ref_1.ttt as c12, 
        ref_4.xxxxxxxx as c13, 
        ref_3.student_id as c14
      from 
        students3 as ref_0
              inner join students3 as ref_1
              on (ref_0.xxxxxxxx = ref_1.xxxxxxxx )
            inner join students as ref_2
            on ((ref_0.student_id4 <
-- 1525892152
 ref_1.xxxxxxxx) 
                or (ref_1.xxxxxxxx ^
-- 1518597239
 ref_0.ttt))
          left join students as ref_3
              inner join students3 as ref_4
              on (((ref_4.xxxxxxxx MOD
-- 2093399675
 ref_4.ttt) 
                    and (((((1=1)) 
                          or ((ref_4.ttt =
-- 801621133
 ref_4.xxxxxxxx) 
                            and ((ref_3.student_id3 is not NULL) 
                              or ((select student_id4 from students3)
                                   &
-- 325234047
 ref_4.ttt)))) 
                        or (ref_3.student_id2 &&
-- 1549708776
 ref_4.student_id4)) 
                      or ((ref_4.xxxxxxxx ^
-- 1518597239
 ref_4.ttt) 
                        and ((select ttt from students3)
                             &&
-- 1633066900
 ref_4.xxxxxxxx)))) 
                  and (ref_4.xxxxxxxx ^
-- 420253647
 ref_3.student_id3))
            right join students3 as ref_5
            on (ref_4.xxxxxxxx |
-- 1228198003
 ref_3.student_id)
          on (ref_3.student_id2 %
-- 2122257968
 ref_5.xxxxxxxx)
      where ref_5.xxxxxxxx is not NULL) as subq_0
where (subq_0.c14 is not NULL) 
  or (coalesce(subq_0.c14,
      VALUES
-- 893219053
(
        subq_0.c9)) /
-- 433905328
 subq_0.c2)